import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/models/cart_item_model.dart';

/// Represents a single order placed by the user.
class AppOrder {
  final String id;
  final List<CartItem> items;
  final double subtotal;
  final double shipping;
  final double total;
  final String status; // 'processing' | 'shipped' | 'delivered'
  final DateTime createdAt;

  const AppOrder({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.shipping,
    required this.total,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'items': items.map((e) => e.toMap()).toList(),
        'subtotal': subtotal,
        'shipping': shipping,
        'total': total,
        'status': status,
        'createdAt': Timestamp.fromDate(createdAt),
      };

  factory AppOrder.fromMap(String id, Map<String, dynamic> map) {
    final rawItems = map['items'] as List<dynamic>? ?? [];
    return AppOrder(
      id: id,
      items: rawItems
          .map((e) => CartItem.fromMap(e as Map<String, dynamic>))
          .toList(),
      subtotal: (map['subtotal'] as num).toDouble(),
      shipping: (map['shipping'] as num).toDouble(),
      total: (map['total'] as num).toDouble(),
      status: map['status'] as String? ?? 'processing',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }
}
