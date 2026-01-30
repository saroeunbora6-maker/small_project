import 'package:project_small_app/feature/auth/domain/entities/user.dart';
import 'package:project_small_app/feature/auth/domain/respositories/auth_respository.dart';

class LoginUsecase {
  final AuthRespository authRespository;

  LoginUsecase(this.authRespository);

  Future<User>call(String phone,String password){
    return authRespository.login(phone: phone,password: password);
  }
}