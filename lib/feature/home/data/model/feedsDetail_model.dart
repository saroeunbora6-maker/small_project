import 'package:project_small_app/feature/home/domain/entities/feedsDetail.dart';

class FeedsdetailModel extends ProductDetail{
  FeedsdetailModel({
    required super.id, 
    required super.name, 
    required super.qty,
     required super.type,
      required super.price, 
      required super.desc,
       required super.isFav, 
       required super.nutrition,
        required super.review,
         required super.imageUrl});

        factory FeedsdetailModel.fromjson(Map<String,dynamic>json,String ID){
          return FeedsdetailModel(
            id: json["id"], 
            name: json["name"], 
            qty: json["qty"], 
            type: json["type"],
             price: json["price"],
              desc: json["desc"], 
              isFav: json["isFav"],
               nutrition: json["nutrition"], 
               review: json["review"], 
               imageUrl: json["imageUrl"]
               );
        }
} 