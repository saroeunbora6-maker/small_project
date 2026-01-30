import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:project_small_app/core/routing/app_rout.dart';
import 'package:project_small_app/feature/auth/presentation/screen/loginPage.dart';
import 'package:project_small_app/feature/onboading/onboading_screen.dart';

class AppPageRoute {
  static Route<dynamic>generateRoute(RouteSettings setting){
    switch(setting.name){
      case AppRout.onboad:
        return MaterialPageRoute(builder: (_)=>OnboadingScreen());
      case AppRout.login:
        return MaterialPageRoute(builder: (_)=>Loginpage());
      default:
        return MaterialPageRoute(builder: (_)=>Loginpage());
      
    }

  }
}