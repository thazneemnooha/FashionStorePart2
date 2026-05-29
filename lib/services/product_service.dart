import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/data/product_data.dart';
import 'package:flutter_application_1/models/product_model.dart';

/// Handles all Firestore operations related to products.
class ProductService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ── One-time Migration ────────────────────────────────────────────────────

  /// Uploads all products to Firestore only if the collection is empty.
  /// Safe to call on every app start — skips upload if data already exists.
  Future<void> uploadProductsIfNeeded() async {
    try {
      final snapshot = await _db.collection('products').limit(1).get();

      if (snapshot.docs.isNotEmpty) {
        debugPrint('[ProductService] Products already exist. Skipping upload.');
        return;
      }

      final batch = _db.batch();

      for (final product in allProducts) {
        final docRef = _db.collection('products').doc(product.id);
        batch.set(docRef, product.toMap());
      }

      await batch.commit();
      debugPrint('[ProductService] Uploaded ${allProducts.length} products.');
    } catch (e) {
      debugPrint('[ProductService] Upload failed: $e');
    }
  }

  // ── Read Operations ───────────────────────────────────────────────────────

  /// Fetches all products from Firestore once.
  Future<List<Product>> getAllProducts() async {
    final snapshot = await _db.collection('products').get();
    return snapshot.docs
        .map((doc) => Product.fromMap(doc.data()))
        .toList();
  }

  /// Returns a real-time stream of all products.
  Stream<List<Product>> watchAllProducts() {
    return _db.collection('products').snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => Product.fromMap(doc.data()))
              .toList(),
        );
  }

  /// Fetches products filtered by [category].
  Future<List<Product>> getProductsByCategory(String category) async {
    final snapshot = await _db
        .collection('products')
        .where('category', isEqualTo: category)
        .get();
    return snapshot.docs
        .map((doc) => Product.fromMap(doc.data()))
        .toList();
  }

  /// Fetches a single product by its Firestore document [id].
  Future<Product?> getProductById(String id) async {
    final doc = await _db.collection('products').doc(id).get();
    if (!doc.exists || doc.data() == null) return null;
    return Product.fromMap(doc.data()!);
  }
}
