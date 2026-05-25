class Product {
  final int id;

  final String title;

  final double price;

  final String image;

  final String description;

  final String category;

  final int stock;

  final bool isAsset;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.description,
    required this.category,
    required this.stock,
    this.isAsset = true,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,

      title: json['title'] ?? '',

      price: double.tryParse(json['price'].toString()) ?? 0,

      image: json['image'] ?? '',

      description: json['description'] ?? '',

      category: json['category'] ?? '',

      stock: json['stock'] ?? 0,

      isAsset: true,
    );
  }
}
