
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/bloc.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/event.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/state.dart';
import 'package:project_small_app/feature/auth/presentation/screen/loginPage.dart';
import 'package:project_small_app/feature/home/presentation/screen/home_screen.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  

  @override
  State<SplashPage> createState() => _SplashPageState();

  
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<AuthBloc>().add(CheckAuthEvent());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: BlocListener<AuthBloc, AuthStae>(
        listener: (context, state)async {
          await Future.delayed(const Duration(seconds: 2)); // smooth UX
          if (state is AuthAuthenticated) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
          }
          if (state is AuthUnauthenticated) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const Loginpage()),
            );
          }
        },
        child: const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
    );
  }
}