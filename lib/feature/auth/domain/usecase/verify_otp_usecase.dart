

import 'package:project_small_app/feature/auth/data/model/verify_otp_model.dart';
import 'package:project_small_app/feature/auth/domain/respositories/auth_respository.dart';

class VerifyOtpUsecase {
  final AuthRespository authRespository;

  VerifyOtpUsecase(this.authRespository);

  Future<VerifyOtpModel> call(String phone, String otp) {
    return authRespository.verifyOtp(phone, otp);
  }
}