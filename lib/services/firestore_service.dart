import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/models/cart_item_model.dart';
import 'package:flutter_application_1/models/order_model.dart';

/// Centralised service for all user-specific Firestore operations.
///
/// Firestore structure:
///   users/{uid}                       — user profile document
///   users/{uid}/cart/{productId}      — cart items (productId = doc id)
///   users/{uid}/orders/{orderId}      — past orders
class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// The UID of the currently signed-in user.
  String get _uid => FirebaseAuth.instance.currentUser!.uid;

  // ── Collection helpers ─────────────────────────────────────────────────────

  CollectionReference<Map<String, dynamic>> get _cartRef =>
      _db.collection('users').doc(_uid).collection('cart');

  CollectionReference<Map<String, dynamic>> get _ordersRef =>
      _db.collection('users').doc(_uid).collection('orders');

  DocumentReference<Map<String, dynamic>> get _userRef =>
      _db.collection('users').doc(_uid);

  // ── User Profile ───────────────────────────────────────────────────────────

  /// Creates or updates the user document on login / registration.
  Future<void> createUserProfile({
    required String email,
    String displayName = '',
  }) async {
    try {
      await _userRef.set({
        'uid': _uid,
        'email': email,
        'displayName': displayName,
        'createdAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (e) {
      debugPrint('[FirestoreService] createUserProfile error: $e');
    }
  }

  /// Fetches the user's profile document once.
  Future<Map<String, dynamic>?> getUserProfile() async {
    try {
      final doc = await _userRef.get();
      return doc.data();
    } catch (e) {
      debugPrint('[FirestoreService] getUserProfile error: $e');
      return null;
    }
  }

  // ── Cart ───────────────────────────────────────────────────────────────────

  /// Real-time stream of all cart items for the current user.
  Stream<List<CartItem>> watchCart() {
    return _cartRef.snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => CartItem.fromMap(doc.data()))
              .toList(),
        );
  }

  /// Adds a product to the cart. If it already exists, increments quantity.
  Future<void> addToCart(CartItem item) async {
    try {
      final docRef = _cartRef.doc(item.productId);
      final existing = await docRef.get();

      if (existing.exists) {
        final currentQty =
            (existing.data()?['quantity'] as num?)?.toInt() ?? 1;
        await docRef.update({'quantity': currentQty + 1});
      } else {
        await docRef.set(item.toMap());
      }
    } catch (e) {
      debugPrint('[FirestoreService] addToCart error: $e');
    }
  }

  /// Removes a product from the cart by productId.
  Future<void> removeFromCart(String productId) async {
    try {
      await _cartRef.doc(productId).delete();
    } catch (e) {
      debugPrint('[FirestoreService] removeFromCart error: $e');
    }
  }

  /// Sets the quantity of a cart item. Removes it if quantity reaches 0.
  Future<void> updateCartQuantity(String productId, int quantity) async {
    try {
      if (quantity <= 0) {
        await removeFromCart(productId);
      } else {
        await _cartRef.doc(productId).update({'quantity': quantity});
      }
    } catch (e) {
      debugPrint('[FirestoreService] updateCartQuantity error: $e');
    }
  }

  /// Clears all items from the user's cart.
  Future<void> clearCart() async {
    try {
      final snapshot = await _cartRef.get();
      final batch = _db.batch();
      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();
    } catch (e) {
      debugPrint('[FirestoreService] clearCart error: $e');
    }
  }

  // ── Orders ─────────────────────────────────────────────────────────────────

  /// Real-time stream of all orders, sorted by date descending.
  Stream<List<AppOrder>> watchOrders() {
    return _ordersRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => AppOrder.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  /// Places a new order from the current cart items and clears the cart.
  Future<void> placeOrder(List<CartItem> items) async {
    try {
      const shipping = 15.0;
      final subtotal = items.fold<double>(0, (sum, i) => sum + i.totalPrice);
      final total = subtotal + shipping;

      final orderRef = _ordersRef.doc();
      final order = AppOrder(
        id: orderRef.id,
        items: items,
        subtotal: subtotal,
        shipping: shipping,
        total: total,
        status: 'processing',
        createdAt: DateTime.now(),
      );

      await orderRef.set(order.toMap());
      await clearCart();
    } catch (e) {
      debugPrint('[FirestoreService] placeOrder error: $e');
    }
  }
}
