// ─── 1. MODEL ────────────────────────────────────────────────────────────────
// lib/features/products/data/models/product_model.dart

class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final double ratingRate;
  final int ratingCount;

  const ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.ratingRate, //
    required this.ratingCount,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'] as int,
    title: json['title'] as String,
    price: (json['price'] as num).toDouble(),
    description: json['description'] as String,
    category: json['category'] as String,
    image: json['image'] as String,
    ratingRate: (json['rating']['rate'] as num).toDouble(),
    ratingCount: json['rating']['count'] as int, //
  );

  static List<ProductModel> parseList(List<dynamic> jsonList) {
    return jsonList.map((e) => ProductModel.fromJson(e as Map<String, dynamic>)).toList(growable: false); //
  }
}
