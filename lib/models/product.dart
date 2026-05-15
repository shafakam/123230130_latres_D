class Product {
  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.thumbnail,
    required this.images,
  });

  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String brand;
  final String thumbnail;
  final List<String> images;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String? ?? '-',
      description: json['description'] as String? ?? '-',
      category: json['category'] as String? ?? '-',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      stock: json['stock'] as int? ?? 0,
      brand: json['brand'] as String? ?? 'Tanpa brand',
      thumbnail: json['thumbnail'] as String? ?? '',
      images: (json['images'] as List<dynamic>? ?? const [])
          .map((image) => image.toString())
          .toList(),
    );
  }

  factory Product.fromCartJson(Map<dynamic, dynamic> json) {
    final thumbnail = json['thumbnail']?.toString() ?? '';
    return Product(
      id: (json['productId'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? '-',
      description: json['description']?.toString() ?? '-',
      category: json['category']?.toString() ?? '-',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      brand: json['brand']?.toString() ?? 'Tanpa brand',
      thumbnail: thumbnail,
      images: thumbnail.isEmpty ? const [] : [thumbnail],
    );
  }

  Map<String, dynamic> toCartJson({
    required String username,
    required int quantity,
  }) {
    return {
      'username': username,
      'productId': id,
      'title': title,
      'description': description,
      'category': category,
      'price': price,
      'discountPercentage': discountPercentage,
      'rating': rating,
      'stock': stock,
      'brand': brand,
      'thumbnail': thumbnail,
      'quantity': quantity,
    };
  }
}
