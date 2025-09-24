class ProductModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final int stock;
  final String thumbnail;
  final double discountPercentage;
  final double rating;
  const ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.stock,
    required this.thumbnail,
    required this.discountPercentage,
    required this.rating,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      title: json['title'] ?? "",
      description: json['description'] ?? "",
      price: (json['price'] as num).toDouble(),
      stock: json['stock'] as int,
      thumbnail: json['thumbnail'] ?? '',
      discountPercentage: (json['discountPercentage'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'stock': stock,
      'thumbnail': thumbnail,
      'discountPercentage': discountPercentage,
      'rating': rating,
    };
  }

  ProductModel copyWith({
    String? title,
    String? description,
    double? price,
    int? stock,
    String? thumbnail,
    double? discountPercentage,
    double? rating,
  }) {
    return ProductModel(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      thumbnail: thumbnail ?? this.thumbnail,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      rating: rating ?? this.rating,
    );
  }
}
