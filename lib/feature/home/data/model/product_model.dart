class ProductModel {
  final int id;
  final String image, title, description;
  final double price;

  ProductModel({
    required this.id,
    required this.image,
    required this.title,
    required this.description,
    required this.price,
  });
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      price: json['price'],
      image: json['thumbnail'],
      title: json['title'],
      description: json['description'],
    );
  }
}
