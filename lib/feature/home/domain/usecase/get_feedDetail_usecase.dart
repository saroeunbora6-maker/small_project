import 'package:project_small_app/feature/home/domain/entities/feedsDetail.dart';
import 'package:project_small_app/feature/home/domain/repository/home_repo.dart';

class GetFeeddetailUsecase {
  final HomeRepo repo;

  GetFeeddetailUsecase({required this.repo});
  Future<ProductDetail>call(String ID){
  return repo.getDetailpage(ID);
  }
}