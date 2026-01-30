import 'package:project_small_app/feature/home/domain/entities/banner.dart';

class BannerModel extends BannerPoster{
  BannerModel({required super.id, required super.imageUrl});

  factory BannerModel .fromjson(Map<String,dynamic>json){
    return BannerModel(id: json["id"], imageUrl: json["imageUrl"]);
  }
}