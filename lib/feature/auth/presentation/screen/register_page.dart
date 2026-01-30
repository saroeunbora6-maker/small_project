
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/bloc.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/event.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/state.dart';

class RegisterPage extends StatefulWidget {
   RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
   final _pagecontroller=PageController();

  final _namecotroller =TextEditingController(); 

  final _passController =TextEditingController();

  final _phoneController=TextEditingController();

  final _otpcoController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Register"),
      ),
      body: BlocListener<AuthBloc,AuthStae>(
      listener: (context,state){
        if(state is OtpSentSucces)_pagecontroller.jumpToPage(1);
        if(state is OtpVerifySucce) _pagecontroller.jumpToPage(2);
        if(state is AuthSucces){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("welcom ${state.name}")));
        }
      },
      child: PageView(
        controller: _pagecontroller,
        children: [
          _buildphoneStep(),
          _buildVerifyOtpStep(),
          _buildPasswordAndNameStep()
        ],
      ),
      ),
      
    );
  }

  Widget _buildphoneStep(){
    return Column(
      children: [
        TextField(
          controller: _phoneController,
          decoration: InputDecoration(
            labelText: "phone"
          ),
        
        ),
        ElevatedButton(
          onPressed: (){
            context.read<AuthBloc>().add(SentOtpEvent(phone: _phoneController.text));
          },
           child: Text("Next"))
      ],
    );
  }
  Widget _buildVerifyOtpStep(){
    return Column(
      children: [
        TextField(
          controller: _otpcoController,
          decoration: InputDecoration(
            labelText: "otp"
          ),
        
        ),
        ElevatedButton(
          onPressed: (){
            context.read<AuthBloc>().add(VerifyOtpEvent(otp: _otpcoController.text));
          },
           child: Text("Next"))
      ],
    );
  }
  Widget _buildPasswordAndNameStep(){
    return Column(
      children: [
        TextField(
          controller: _passController,
          decoration: InputDecoration(
            labelText: "password",
          ),
        ),
        TextField(
          controller: _namecotroller,
          decoration: InputDecoration(
            labelText: "Name",
          ),
        ),
        ElevatedButton(
          onPressed: (){
            context.read<AuthBloc>().add(CompleteRegisterEvent(
              phone: _phoneController.text, 
              password:_passController.text,
               name: _namecotroller.text));
          },
           child: Text("Confirm"))
      ],
    );
  }
}