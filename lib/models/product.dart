// Ye model class ek single product catalog item ka structure define karti hai
class Product {
  final String id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final double originalPrice;
  // Har product ek category se belong karta hai — chip filter ke liye use hota hai
  final String category;
  bool isFavorite;
  // Stock count — admin panel mein inventory management ke liye
  int stock;

  // Constructor saare required product details set karta hai
  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.originalPrice,
    required this.category,
    this.isFavorite = false,
    this.stock = 0,
  });

  /// Backend server response (JSON) ko parse karke Dart object me convert karne ke liye
  /// Null-safety checks lagaye hain taaki crash na ho
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String? ?? DateTime.now().toString(),
      title: json['title'] as String? ?? 'Unknown Product',
      description: json['description'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['imageUrl'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['reviewCount'] as int? ?? 0,
      originalPrice: (json['originalPrice'] as num?)?.toDouble() ?? 0.0,
      category: json['category'] as String? ?? 'Other',
      isFavorite: json['isFavorite'] as bool? ?? false,
      stock: json['stock'] as int? ?? 0,
    );
  }
}
