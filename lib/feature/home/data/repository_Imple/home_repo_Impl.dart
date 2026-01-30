
import 'package:project_small_app/feature/home/data/model/banner_model.dart';
import 'package:project_small_app/feature/home/data/model/best_seller_model.dart';
import 'package:project_small_app/feature/home/data/model/feed_model.dart';
import 'package:project_small_app/feature/home/data/model/feedsDetail_model.dart';
import 'package:project_small_app/feature/home/data/remot_datasoure/home_remot_datasourse.dart';
import 'package:project_small_app/feature/home/domain/entities/banner.dart';
import 'package:project_small_app/feature/home/domain/entities/feedsDetail.dart';
import 'package:project_small_app/feature/home/domain/entities/products.dart';
import 'package:project_small_app/feature/home/domain/repository/home_repo.dart';

class HomeRepoImpl implements HomeRepo{
  final HomeRemotDatasourse homeRemotDatasourse;

  HomeRepoImpl( this.homeRemotDatasourse);
  
  @override
  Future<List<BannerPoster>>getBanner() async{
   final jsonList = await homeRemotDatasourse.getBanner();
   return jsonList.map((json)=>BannerModel.fromjson(json)).toList();
  }

  @override
  Future<List<Products>> getFeed()async {
    final jsonList=await homeRemotDatasourse.getFeed();
    return jsonList.map((json)=>FeedModel.fromjson(json)).toList();
  }
  
  @override
  Future<List<Products>> getBestSelling() async{
   final jsonList=await homeRemotDatasourse.getBestSelling();
   return jsonList.map((json)=>BestSellerModel.fromjson(json)).toList();
  }
  
  @override
  Future<ProductDetail>getDetailpage(String ID)async {
    final data=await homeRemotDatasourse.getDetailpage(ID);
    return FeedsdetailModel.fromjson(data,ID);
  }
  
 
}