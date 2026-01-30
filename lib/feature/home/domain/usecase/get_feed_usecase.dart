
import 'package:project_small_app/feature/home/domain/entities/products.dart';
import 'package:project_small_app/feature/home/domain/repository/home_repo.dart';

class GetFeedUsecase {
  final HomeRepo repo;

  GetFeedUsecase({required this.repo});
  Future<List<Products>>call(){
    return repo.getFeed();
  }
}