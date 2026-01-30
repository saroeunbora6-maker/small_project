abstract class AuthEvent{}

class GetStartPressed extends AuthEvent{}
class LoginEvent extends AuthEvent{
  final String phone;
  final String password;
  LoginEvent({required this.phone, required this.password});
}
class SentOtpEvent extends AuthEvent{
  final String phone;

  SentOtpEvent({required this.phone});
}
class VerifyOtpEvent extends AuthEvent{
  final String otp;

  VerifyOtpEvent({required this.otp});
}
class CompleteRegisterEvent extends AuthEvent{
  final String phone,password,name;

  CompleteRegisterEvent({required this.phone, required this.password, required this.name});
}
class ResentPasswordEvent extends AuthEvent{
  final String phone;
  final String otp;
  final String newpassword;
  final String confirmPass;

  ResentPasswordEvent({required this.phone, required this.otp, required this.newpassword, required this.confirmPass});
}
class VerifyOtpForResetEvent extends AuthEvent{
  final String phone;
  final String otp;

  VerifyOtpForResetEvent({required this.phone, required this.otp});
}
class ForgotPasswordEvent extends AuthEvent{
  final String phone;

  ForgotPasswordEvent({required this.phone});
}