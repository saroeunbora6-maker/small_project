

import 'package:project_small_app/feature/auth/data/model/otp_send_model.dart';
import 'package:project_small_app/feature/auth/domain/respositories/auth_respository.dart';

class OtpSendUsecase {
  final AuthRespository authRespository;

  OtpSendUsecase( this.authRespository);

  Future<OtpSentModel> call(String phone) {
    return authRespository.sentOtp(phone);
  }
}