class Product {
  final int id;
  final String name;
  final double price;
  final bool isActive;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.isActive,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final rawPrice = json['price'];
    final price = rawPrice is num
        ? rawPrice.toDouble()
        : double.tryParse(rawPrice.toString()) ?? 0.0;

    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      price: price,
      isActive: (json['isActive'] as bool?) ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'price': price,
      'isActive': isActive,
    };
  }
}
