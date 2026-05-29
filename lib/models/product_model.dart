/// Represents a single product in the FashionStore.
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String imageUrl;
  final String category;
  final List<String> sizes;
  final List<String> colors; // stored as hex strings e.g. '#000000'
  final bool isNew;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.category,
    required this.sizes,
    required this.colors,
    this.isNew = false,
  });

  /// Converts this product to a Map for Firestore upload.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'rating': rating,
      'imageUrl': imageUrl,
      'category': category,
      'sizes': sizes,
      'colors': colors,
      'isNew': isNew,
    };
  }

  /// Creates a Product from a Firestore document map.
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      price: (map['price'] as num).toDouble(),
      rating: (map['rating'] as num).toDouble(),
      imageUrl: map['imageUrl'] as String,
      category: map['category'] as String,
      sizes: List<String>.from(map['sizes'] as List),
      colors: List<String>.from(map['colors'] as List),
      isNew: map['isNew'] as bool? ?? false,
    );
  }
}
