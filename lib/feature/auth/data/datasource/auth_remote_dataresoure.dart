
import 'package:dio/dio.dart';
import 'package:project_small_app/core/network/api_client.dart';

class AuthRemoteDataresoure {
  final ApiClient apiClient;

  AuthRemoteDataresoure(this.apiClient);
  
  Future<String>login(String phone,String password)async{
   try{
    final respon=await apiClient.dio.post(
       '/api/auth/login',
      data: {"phoneNumber":phone,"password":password}
    );

    if(respon.data["success"]==true){
      return respon.data["data"]["token"];
    }else{
      throw Exception(respon.data["message"]);
    }
   }on DioException catch(e){
    throw Exception(e.response?.data["message"]??"login failed");
   }
  }

  Future<Map<String,dynamic>>sendRequestOTP(String phone)async{
    try{
      final respon=await apiClient.dio.post(
         '/api/auth/register/send-otp',
         data: {"phoneNumber": phone},
      );
      if(respon.data["success"]==true){
        return respon.data;
      }else{
        throw Exception(respon.data["message"]);  
      }
    }on DioException catch(e){
      throw Exception(e.response?.data["message"]?? "Login failed");
    }
  }
  
  Future<Map<String,dynamic>>verifyOTp(String phone ,String otp)async{
    try{
      final respon=await apiClient.dio.post(
         '/api/auth/register/verify-otp',
         data: {
          "phoneNumber":phone,
          "otp":otp,
         }
      );
      if(respon.data["success"]==true){
        return respon.data;
      }else{
        throw Exception(respon.data["message"]);
      }
    }on DioException catch(e){
      throw Exception(e.response?.data["message"]?? "Login failed");
    }

  }

  Future<Map<String,dynamic>>register(
    String phone,
    String otp,
    String password,
    String confirm,
    String name,
    String gender,
    String dob,
  )async{
    try{
      final respon=await apiClient.dio.post(
      'api/auth/register',
      data: {
         "phoneNumber": phone,
          "otp":otp,
          "password":password,
          "confirmPassword":confirm,
          "name":name,
          "gender":gender,
          "dob":dob
      }
    );
    if(respon.data["success"]==true){
      return respon.data;
    }else{
      throw Exception(respon.data["message"]);
    }
    }on DioException catch(e){
      throw Exception(e.response?.data["message"]?? "Login failed");
    }
  }
  Future<void>  resetPassword(String phone,String newPassword) async{
     await Future.delayed(const Duration(seconds: 1));
     //Mock data
  }
}