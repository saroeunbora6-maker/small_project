import 'package:project_small_app/feature/home/domain/entities/banner.dart';
import 'package:project_small_app/feature/home/domain/repository/home_repo.dart';

class GetBennerUsecase {
  final HomeRepo repo;

  GetBennerUsecase({required this.repo});
  Future<List<BannerPoster>>call(){
    return repo.getBanner();
  }
}