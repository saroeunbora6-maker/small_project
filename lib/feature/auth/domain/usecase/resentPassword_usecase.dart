import 'package:project_small_app/feature/auth/domain/respositories/auth_respository.dart';

class ResentpasswordUsecase {
  final AuthRespository authRespository;

  ResentpasswordUsecase({required this.authRespository});
    Future<void> call(String phone, String password) {
    return authRespository.resetPassword(phone, password);
  }
}