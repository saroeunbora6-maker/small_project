import 'package:project_small_app/feature/home/data/models/productModel.dart';
import 'package:project_small_app/feature/home/data/models/promotionModel.dart';

class HomeDataModel {
  final List<PromotionModel> promotions;
  final List<ProductModel> feed;
  final List<ProductModel> bestSelling;

  HomeDataModel({
    required this.promotions,
    required this.feed,
    required this.bestSelling,
  });

  factory HomeDataModel.fromJson(Map<String, dynamic> json) {
    return HomeDataModel(
      promotions: (json['promotions'] as List)
          .map((e) => PromotionModel.fromJson(e))
          .toList(),
      feed: (json['feed'] as List)
          .map((e) => ProductModel.fromJson(e))
          .toList(),
      bestSelling: (json['bestSelling'] as List)
          .map((e) => ProductModel.fromJson(e))
          .toList(),
    );
  }
}
