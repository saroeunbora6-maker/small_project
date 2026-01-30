import 'package:project_small_app/feature/home/domain/entities/banner.dart';
import 'package:project_small_app/feature/home/domain/entities/feedsDetail.dart';
import 'package:project_small_app/feature/home/domain/entities/products.dart';

abstract class HomeRepo {
  Future<List<BannerPoster>>getBanner();
  Future<List<Products>>getFeed();
  Future<List<Products>>getBestSelling();
  Future<ProductDetail>getDetailpage(String ID);

}