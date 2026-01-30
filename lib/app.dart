import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_small_app/core/injection/injection.dart';
import 'package:project_small_app/core/routing/app_rout.dart';
import 'package:project_small_app/core/routing/page_rout.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/bloc.dart';
import 'package:project_small_app/feature/home/presentation/bloc/home_bloc.dart';

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    // return BlocProvider(
    // create: (_)=>sl<AuthBloc>(),
    // child: MaterialApp(
    //   home: OnboadingScreen(),
    //   debugShowCheckedModeBanner: false,
    // ),
    
    // );
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<AuthBloc>()),
        BlocProvider.value(value: sl<HomeBloc>()),
      ], 
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: AppRout.onboad,
        onGenerateRoute: AppPageRoute.generateRoute,
      ),
      );
  }
}