class CartItem {
  const CartItem({
    required this.username,
    required this.productId,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.thumbnail,
    required this.quantity,
  });

  final String username;
  final int productId;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String brand;
  final String thumbnail;
  final int quantity;

  double get subtotal => price * quantity;

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'productId': productId,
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

  factory CartItem.fromJson(Map<dynamic, dynamic> json) {
    return CartItem(
      username: json['username']?.toString() ?? '',
      productId: (json['productId'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? '-',
      description: json['description']?.toString() ?? '-',
      category: json['category']?.toString() ?? '-',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      brand: json['brand']?.toString() ?? 'Tanpa brand',
      thumbnail: json['thumbnail']?.toString() ?? '',
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
    );
  }
}
