/// Represents a single item stored in a user's Firestore cart.
class CartItem {
  final String productId;
  final String name;
  final String imageUrl;
  final double price;
  final int quantity;
  final String size;

  const CartItem({
    required this.productId,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.quantity,
    required this.size,
  });

  double get totalPrice => price * quantity;

  Map<String, dynamic> toMap() => {
        'productId': productId,
        'name': name,
        'imageUrl': imageUrl,
        'price': price,
        'quantity': quantity,
        'size': size,
      };

  factory CartItem.fromMap(Map<String, dynamic> map) => CartItem(
        productId: map['productId'] as String,
        name: map['name'] as String,
        imageUrl: map['imageUrl'] as String,
        price: (map['price'] as num).toDouble(),
        quantity: (map['quantity'] as num).toInt(),
        size: map['size'] as String? ?? 'M',
      );

  CartItem copyWith({int? quantity}) => CartItem(
        productId: productId,
        name: name,
        imageUrl: imageUrl,
        price: price,
        quantity: quantity ?? this.quantity,
        size: size,
      );
}
