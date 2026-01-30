class AuthRemoteDataresoure {
  Future<Map<String,dynamic>>login(String phone,String password)async{
    await Future.delayed(Duration(seconds: 1));
    if(phone=="0987654321" && password=="123456"){
      return {"id":'1',"phone":"0987654321","name":"bora"};
    }else{
      throw Exception('Invalid Credentials');
    }
  }
  Future<Map<String,dynamic>>register(String phone, String password,String name)async{
    await Future.delayed(Duration(seconds: 1));
     return {"id":'1',"phone":"0987654321","name":"bora"};
  }
  Future<void>  resetPassword(String phone,String newPassword) async{
     await Future.delayed(const Duration(seconds: 1));
     //Mock data
  }
}