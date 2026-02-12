

import 'package:project_small_app/feature/auth/data/model/register_model.dart';
import 'package:project_small_app/feature/auth/domain/respositories/auth_respository.dart';

class RegisterUsecase {
  final AuthRespository authRespository;
  RegisterUsecase(this.authRespository);

  Future<RegisterModel> call(
    String phone,
    String otp,
    String password,
    String confirm,
    String name,
    String gender,
    String dob,
  ) {
    return authRespository.register(
      phone: phone,
      otp: otp,
      password: password,
      confirm: confirm,
      name: name,
      gender: gender,
      dob: dob,
    );
  }
}