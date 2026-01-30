import 'package:project_small_app/feature/home/domain/entities/banner.dart';
import 'package:project_small_app/feature/home/domain/entities/feedsDetail.dart';
import 'package:project_small_app/feature/home/domain/entities/products.dart';

abstract class HomeState {}

class HomeInitail extends HomeState{}

class HomeLoading extends HomeState{}

class HomeLoaded extends HomeState{
  final List<BannerPoster> banners;
  final List<Products>feeds;
  final List<Products>bestSelling;

  HomeLoaded({required this.banners,required this.feeds,required this.bestSelling});
}
class FeedDetailLoaded extends HomeState{
  final ProductDetail productDetail;

  FeedDetailLoaded({required this.productDetail});
}
class HomeError extends HomeState{
  final String message;
  HomeError({required this.message});
  
}
