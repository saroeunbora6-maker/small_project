
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_small_app/feature/auth/domain/usecase/login_usecase.dart';
import 'package:project_small_app/feature/auth/domain/usecase/register_usecase.dart';
import 'package:project_small_app/feature/auth/domain/usecase/resentPassword_usecase.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/event.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/state.dart';

class AuthBloc extends Bloc<AuthEvent,AuthStae>{
  final LoginUsecase loginUsecase;
  final RegisterUsecase registerUsecase;
  final ResentpasswordUsecase resentpasswordUsecase;

  AuthBloc(this.loginUsecase,this.registerUsecase,this.resentpasswordUsecase):super(AuthInitail()){
    on<GetStartPressed>((event, emit) async {
      emit(OnboardLoading());
      await Future.delayed(const Duration(seconds: 1));
      emit(OnboardNavigateLogin());
    });
    on<LoginEvent>((event,emit)async{
      emit(AuthLoadin());
      try{
        final user=await loginUsecase(event.phone,event.password);
        emit(AuthSucces(name: user.name));
      }catch(e){
        emit(AuthError(message: e.toString()));
      }
    });
    on<SentOtpEvent>((event,emit)async{
      emit(AuthLoadin());
      await Future.delayed(Duration(seconds: 1));
      emit(OtpSentSucces());
    });
    on<VerifyOtpEvent>((event,emit)async{
      emit(AuthLoadin());
      if(event.otp=="1234"){
        emit(OtpVerifySucce());
      }else{
        emit(AuthError(message: "Invalid OTP"));
      }
    });
    on<CompleteRegisterEvent>((event,emit)async{
      emit(AuthLoadin());
      try{
        final user=await registerUsecase(
          event.phone,
          event.password,
          event.name,
        );
        emit(AuthSucces(name: user.name));
      }catch(e){
        emit(AuthError(message: e.toString()));
      }
    });
    on<VerifyOtpForResetEvent>((event,emit){
      emit(AuthLoadin());
      if(event.otp=="1234"){
        emit(OtpVerifyForsucce());
      }else{
        emit(AuthError(message: "Invalid otp"));
      }
    });
    on<ForgotPasswordEvent>((event,emit){
      emit(AuthLoadin());
      try{
        emit(OtpsentForResetsucce());
      }catch(e){
        emit(AuthError(message: "Invalid Otp"));
      }
    });
    on<ResentPasswordEvent>((event,emit)async{
      emit(AuthLoadin());
      try{
        if(event.newpassword.length<6){
          emit(AuthError(message: "Password must be at least 6 characters"));
          return;
        }
        if(event.newpassword != event.confirmPass){
          emit(AuthError(message: "Password do not Match"));
          return;
        }
        await resentpasswordUsecase (event.phone,event.newpassword);
        emit(PasswordSucces(message: "Welcom to homePage"));

      }catch(e){
        emit(AuthError(message: e.toString()));
      }
    });
  }
}