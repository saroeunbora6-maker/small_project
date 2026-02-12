import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:project_small_app/core/routing/app_rout.dart';
import 'package:project_small_app/feature/account/presiontation/screen/profile_page.dart';
import 'package:project_small_app/feature/auth/presentation/screen/loginPage.dart';
import 'package:project_small_app/feature/home/presentation/screen/cart_page.dart';
import 'package:project_small_app/feature/home/presentation/screen/explore_page.dart';
import 'package:project_small_app/feature/home/presentation/screen/favorite_page.dart';
import 'package:project_small_app/feature/onboading/onboading_screen.dart';
import 'package:project_small_app/feature/plushscreen/plushscreen.dart';

class AppPageRoute {
  static Route<dynamic>generateRoute(RouteSettings setting){
    switch(setting.name){
      case AppRout.onboad:
        return MaterialPageRoute(builder: (_)=>OnboadingScreen());
      case AppRout.login:
        return MaterialPageRoute(builder: (_)=>Loginpage());
       case AppRout.plash:
        return MaterialPageRoute(builder: (_)=>SplashPage());
       case AppRout.explore:
        return MaterialPageRoute(builder: (_)=>ExplorePage());
         case AppRout.cart:
        return MaterialPageRoute(builder: (_)=>CartPage());
         case AppRout.favorite:
        return MaterialPageRoute(builder: (_)=>FavoritePage());
         case AppRout.account:
        return MaterialPageRoute(builder: (_)=>ProfileScreen());
      default:
        return MaterialPageRoute(builder: (_)=>Loginpage());
      
    }

  }
}