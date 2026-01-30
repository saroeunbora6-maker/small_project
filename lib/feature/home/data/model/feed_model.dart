
import 'package:project_small_app/feature/home/domain/entities/products.dart';

class FeedModel extends Products{
  FeedModel({required super.id, required super.name, required super.qty, required super.type, required super.price, required super.imageUrl});
   factory FeedModel.fromjson(Map<String,dynamic>json){
    return FeedModel(
      id: json["id"],
       name: json["name"], 
       qty: json["qty"], 
       type: json["type"],
        price: json["price"],
         imageUrl: json["imageUrl"]);
   }
}