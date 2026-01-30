import 'package:project_small_app/feature/auth/data/datasource/auth_remote_dataresoure.dart';
import 'package:project_small_app/feature/auth/data/model/user_model.dart';
import 'package:project_small_app/feature/auth/domain/entities/user.dart';
import 'package:project_small_app/feature/auth/domain/respositories/auth_respository.dart';

class RespositoryImpl implements AuthRespository{
  final AuthRemoteDataresoure remot;

  RespositoryImpl(this.remot);
   @override
   Future<User>login({required String phone,required String password})async{
    final json=await remot.login(phone, password);
    return UserModel.fromJson(json);
   }
   
     @override
     Future<User> register({required String phone, required String password, required String name}) async{
    final json=await remot.register(phone, password, name);
    return UserModel.fromJson(json);
     }
   
     @override
     Future<void> sentOtp(String phone) async{
     }
   
     @override
     Future<bool> verifyOtp(String name, String Otp) async =>Otp=="1234";
     
       @override
       Future<void> resetPassword(String phone, String password) {
        return remot.resetPassword(phone, password);
       }
    

}