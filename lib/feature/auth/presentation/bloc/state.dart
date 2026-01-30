abstract class AuthStae{}
class AuthInitail extends AuthStae{}
class AuthLoadin extends AuthStae{}
class OnboardLoading extends AuthStae {}
class OnboardNavigateLogin extends AuthStae{}
class AuthSucces extends AuthStae{
  final String name;
  AuthSucces({required this.name});
}
class AuthError extends AuthStae{
  final String message;

  AuthError({required this.message});
}
class OtpSentSucces extends AuthStae{}

class OtpVerifySucce extends AuthStae{}

class OtpsentForResetsucce extends AuthStae{}

class OtpVerifyForsucce extends AuthStae{}

class PasswordSucces extends AuthStae{
  final String message;

  PasswordSucces({required this.message});
}