
import 'package:project_small_app/feature/auth/domain/respositories/auth_respository.dart';

class LoginUsecase {
  final AuthRespository authRespository;

  LoginUsecase(this.authRespository);

  Future<String>call(String phone,String password){
    return authRespository.login(phone: phone,password: password);
  }
}