class ProductModel {
  final int id;
  final String name;
  final int qty;
  final String type;
  final double price;
  final String desc;
  final double nutrition;
  final int review;
  final String imageUrl;
  final bool fav;

  ProductModel({
    required this.id,
    required this.name,
    required this.qty,
    required this.type,
    required this.price,
    required this.desc,
    required this.nutrition,
    required this.review,
    required this.imageUrl,
    required this.fav,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      qty: json['qty'],
      type: json['type'],
      price: json['price'].toDouble(),
      desc: json['desc'],
      nutrition: json['nutrition'].toDouble(),
      review: json['review'],
      imageUrl: json['imageUrl'],
      fav: json['fav'],
    );
  }
}
