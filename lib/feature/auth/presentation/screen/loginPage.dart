import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/bloc.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/state.dart';
import 'package:project_small_app/feature/auth/presentation/screen/register_page.dart';
import 'package:project_small_app/feature/auth/presentation/screen/resentpassword.dart';
import 'package:project_small_app/feature/auth/presentation/widget/login_form.dart';
import 'package:project_small_app/feature/home/presentation/screen/home_screen.dart';

class Loginpage extends StatelessWidget {
  const Loginpage({super.key});

  @override
  Widget build(BuildContext context) {
     return Scaffold(
      body: Column(
        children: [
          Spacer(),
           Image.asset("asset/logo/Group.png"),
          BlocListener<AuthBloc, AuthStae>(
            listener: (context, state) {
              if (state is AuthSucces) {
                Navigator.push(
                  context,
                   MaterialPageRoute(builder: (_)=>HomeScreen())
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Success',
                      style: TextStyle(color: Colors.white),
                    ),
                    backgroundColor: Colors.green,
                  ),
                );
              }
                if (state is AuthError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                     state.message,
                      style: TextStyle(color: Colors.white),
                    ),
                    backgroundColor: Colors.red,
                  ),
                );
              }
              
            },
            child: LoginForm(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Do you have an acount?"),
              TextButton(
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterPage()));
                }, 
                child: Text("Reginster"))
            ],
          ),
      
          TextButton(
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotPassword()));
            }, 
            child:Text("Forget Password")),
                SizedBox(height: 250,),
        ],
        
      ),
    );
  }
}