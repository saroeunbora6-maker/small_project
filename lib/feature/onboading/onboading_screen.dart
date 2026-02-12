import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_small_app/core/storage/token_storage.dart';
import 'package:project_small_app/core/theme/Text_style.dart';
import 'package:project_small_app/core/theme/app_color.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/bloc.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/event.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/state.dart';
import 'package:project_small_app/feature/auth/presentation/screen/loginPage.dart';
import 'package:project_small_app/feature/home/presentation/screen/home_screen.dart';

class OnboadingScreen extends StatefulWidget {
  const OnboadingScreen({super.key});

  @override
  State<OnboadingScreen> createState() => _OnboadingScreenState();
}

class _OnboadingScreenState extends State<OnboadingScreen> {
     @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAuth();
    });
  }
  Future<void>_checkAuth()async{
    final tokenStorage =TokenStorage();
    final token=await tokenStorage.getToken();
    
    if(token!=null && token.isNotEmpty){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>HomeScreen()));
    }else{
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (_)=>Loginpage()));
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
            children: [
                Center(
                  child: Image.asset(
                  "asset/image/image boading.jpg",
                  alignment: Alignment.center,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                      return Container(
                          decoration: BoxDecoration(
                              gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [AppColor.primary,AppColor.ternirt]
                              ),
                          ),
                       child: Center(
                          child: Icon(
                          Icons.shopping_bag,
                          size: 200,
                          color: AppColor.primary,
                          ),
                      ),
                      );
                  },
                  ),
                ),
                Positioned(
                    left: 80,
                    bottom: 220,
                child: Column(
                   
                    children: [
                        Text("Welcom",style: AppTextStyle.heading1.copyWith(color: Colors.white),),
                         Text("To our Store",style: AppTextStyle.heading1.copyWith(color: Colors.white),),
                         Text("Get your groceries in as fast as on hour",style: AppTextStyle.smallgrey.copyWith(color: Colors.white),)
                    ],
                ),
                ),

               BlocConsumer<AuthBloc,AuthStae>(
            listener: (context, state) {
              if (state is OnboardNavigateLogin) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => Loginpage()),
                );
              }
            },
           builder: (context, state) {
            return Positioned(
              bottom: 100,
              left: 15,
              right: 15,
              child: InkWell(
                onTap: state is OnboardLoading
                    ? null
                    : () {
                        context.read<AuthBloc>().add(GetStartPressed());
                      },
                child: Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: AppColor.primary,
                  ),  
                  child: Center(
                    child: state is OnboardLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            "Get Start",
                            style: AppTextStyle.heading2
                                .copyWith(color: Colors.white),
                          ),
                  ),
                ),
              ),
            );
          },
)

            ],
        ),
    );
  }
}