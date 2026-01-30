import 'package:project_small_app/feature/home/domain/entities/products.dart';

class BestSellerModel extends Products {
  BestSellerModel({required super.id, required super.name, required super.qty, required super.type, required super.price, required super.imageUrl});
   
  factory BestSellerModel.fromjson(Map<String ,dynamic>json){
    return BestSellerModel(
      id: json["id"], 
      name:json["name"], 
      qty: json["qty"],
       type: json["type"],
        price:json["price"],
         imageUrl: json["imageUrl"],
         );
  }
}