abstract class AuthStae{}

class AuthInitail extends AuthStae{}

class AuthLoadin extends AuthStae{}

class OnboardLoading extends AuthStae {}

class OnboardNavigateLogin extends AuthStae{}

class AuthSucces extends AuthStae{
  final String name;
  AuthSucces({required this.name});
}
class RegisterSuccess extends AuthStae {
  final String phone;

  RegisterSuccess({required this.phone});
}
class AuthError extends AuthStae{
  final String message;

  AuthError({required this.message});
}

class OtpSentSucces extends AuthStae{
  final String otp;

  OtpSentSucces({required this.otp});
}

class OtpVerifySucce extends AuthStae{
  final String message;

  OtpVerifySucce({required this.message});
}

class OtpsentForResetsucce extends AuthStae{}

class OtpVerifyForsucce extends AuthStae{}

class PasswordSucces extends AuthStae{
  final String message;

  PasswordSucces({required this.message});
}
class AuthAuthenticated extends AuthStae{}

class AuthUnauthenticated extends AuthStae{} 