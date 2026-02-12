class PromotionModel {
  final int id;
  final String imageUrl;

  PromotionModel({
    required this.id,
    required this.imageUrl,
  });

  factory PromotionModel.fromJson(Map<String, dynamic> json) {
    return PromotionModel(
      id: json['id'],
      imageUrl: json['imageUrl'],
    );
  }
}
