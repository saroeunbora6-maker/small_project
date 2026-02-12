
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_small_app/core/storage/token_storage.dart';
import 'package:project_small_app/feature/auth/domain/usecase/login_usecase.dart';
import 'package:project_small_app/feature/auth/domain/usecase/otp_send_usecase.dart';
import 'package:project_small_app/feature/auth/domain/usecase/register_usecase.dart';
import 'package:project_small_app/feature/auth/domain/usecase/resentPassword_usecase.dart';
import 'package:project_small_app/feature/auth/domain/usecase/verify_otp_usecase.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/event.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/state.dart';

class AuthBloc extends Bloc<AuthEvent,AuthStae>{
  final LoginUsecase loginUsecase;
  final RegisterUsecase registerUsecase;
  final ResentpasswordUsecase resentpasswordUsecase;
  final TokenStorage tokenStorage;
  final OtpSendUsecase otpSendUsecase;
  final VerifyOtpUsecase verifyOtpUsecase;

  AuthBloc(this.loginUsecase,this.registerUsecase,this.resentpasswordUsecase,this.tokenStorage,this.otpSendUsecase,this.verifyOtpUsecase):super(AuthInitail()){
    on<LoginEvent>((event,emit)async{
      emit(AuthLoadin());
      try{
        final toked=await loginUsecase(event.phone,event.password);
        await tokenStorage.saveToken(toked);
        emit(AuthSucces(name: toked));
      }catch(e){
        emit(AuthError(message: e.toString()));
      }
    });

    on<SentOtpEvent>((event,emit)async{
      emit(AuthLoadin());
     try{
      final data=await otpSendUsecase(event.phone);
      emit(OtpSentSucces(otp: data.data));
     }catch(e){
      emit(AuthError(message: e.toString()));
     }
    });

    on<VerifyOtpEvent>((event,emit)async{
      emit(AuthLoadin());
      try{
          final data=await verifyOtpUsecase(event.otp,event.phone);
          emit(OtpVerifySucce(message: data.message));
      }catch(e){
        emit(AuthError(message:"Otp not match"));
      }
    });

    on<CompleteRegisterEvent>((event,emit)async{
      emit(AuthLoadin());
      try{
        final user=await registerUsecase(
          event.phone,
          event.otp,
          event.password,
          event.confirm,
          event.name,
          event.gender,
          event.dob,
        );
        emit(RegisterSuccess(phone: user.data));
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

        on<CheckAuthEvent>((event, emit) async {
      final token = await tokenStorage.getToken();

      if (token != null && token.isNotEmpty) {
        emit(AuthAuthenticated());
      } else {
        emit(AuthUnauthenticated());
      }
    });
  }
}