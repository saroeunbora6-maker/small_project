import 'package:project_small_app/feature/home/domain/entities/products.dart';
import 'package:project_small_app/feature/home/domain/repository/home_repo.dart';

class GetBestsellingUsecase {
  final HomeRepo repo;

  GetBestsellingUsecase({required this.repo});
  Future<List<Products>>call(){
    return repo.getBestSelling();
  }
}