import 'package:project_small_app/feature/auth/domain/entities/user.dart';
import 'package:project_small_app/feature/auth/domain/respositories/auth_respository.dart';

class RegisterUsecase {
  final AuthRespository authRespository;

  RegisterUsecase( this.authRespository);
   Future<User>call(String phone,String password,String name){
    return authRespository.register(phone: phone, password: password, name: name);
   }
}