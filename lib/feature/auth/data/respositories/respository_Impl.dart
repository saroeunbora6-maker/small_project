import 'package:project_small_app/feature/auth/data/datasource/auth_remote_dataresoure.dart';
import 'package:project_small_app/feature/auth/data/model/otp_send_model.dart';
import 'package:project_small_app/feature/auth/data/model/register_model.dart';
import 'package:project_small_app/feature/auth/data/model/verify_otp_model.dart';
import 'package:project_small_app/feature/auth/domain/respositories/auth_respository.dart';
class RespositoryImpl implements AuthRespository{
  final AuthRemoteDataresoure remot;

  RespositoryImpl(this.remot);
   @override
   Future<String>login({required String phone,required String password})async{
    final json=await remot.login(phone, password);
    return json;
   }
   
     @override
     Future<OtpSentModel> sentOtp(String phone) async{
      final json=await remot.sendRequestOTP(phone);
      return OtpSentModel.fromJson(json);
     }
   
     @override
     Future<VerifyOtpModel> verifyOtp(String phone, String otp)async{
        final json=await remot.verifyOTp(phone, otp);
        return VerifyOtpModel.fromJson(json);
     }
     
       @override
       Future<void> resetPassword(String phone, String password) {
        return remot.resetPassword(phone, password);
       }

  @override
  Future<RegisterModel> register({
    required String phone,
     required String otp, 
     required String password,
      required String confirm, 
      required String name,
       required String gender, 
       required String dob})async {
    final json=await remot.register(
      phone, otp, password, confirm, name, gender, dob);
      return RegisterModel.fromJson(json);
  }
    

}