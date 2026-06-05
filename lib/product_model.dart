class ProductModel {
  int? id;
  String title;
  String description;
  double price;
  String thumbnail;
  String category;
  double? discountPercentage;

  ProductModel({
    this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
    required this.category,
    this.discountPercentage
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      title: json['title'],
      description: json['description'],
      price: json['price'],
      thumbnail: json['thumbnail'],
      category: json['category'],
      discountPercentage: json['discountPercentage']
    );
  }
}
