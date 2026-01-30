import 'package:project_small_app/feature/auth/domain/entities/user.dart';

abstract class AuthRespository {
  Future<User>login({
    required String phone,
   required String password,

  });
  Future<User>register({
    required String phone,
    required String password,
    required String name,
  });
  Future<void>sentOtp(String phone);
  Future<bool>verifyOtp(String name ,String Otp);
  Future<void> resetPassword(String phone, String password);
}