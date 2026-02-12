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
    final String phone;
  final String otp;

  VerifyOtpEvent( this.otp, this.phone);
}
class CompleteRegisterEvent extends AuthEvent{
   final String phone;
  final String otp;
  final String password;
  final String confirm;
  final String name;
  final String gender;
  final String dob;

  CompleteRegisterEvent({
    required this.phone, 
    required this.otp, 
    required this.password,
     required this.confirm, 
     required this.name, 
     required this.gender,
      required this.dob});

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
class CheckAuthEvent extends AuthEvent{}