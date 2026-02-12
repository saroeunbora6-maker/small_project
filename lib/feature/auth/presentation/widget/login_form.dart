import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_small_app/core/theme/Text_style.dart';
import 'package:project_small_app/core/theme/app_color.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/bloc.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/event.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/state.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}
   
class _LoginFormState extends State<LoginForm> {
    final _phoneController=TextEditingController();
    final  _passController=TextEditingController();
    final _formkey=GlobalKey<FormState>();
    bool ishintpassword=true;
      @override
  void dispose() {
    // TODO: implement dispose  
    _passController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
   
     return Form(
      key: _formkey,
      child: Padding(
        padding: const EdgeInsets.all(  25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           
            Text(
              'Login',
              style: AppTextStyle.heading1.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Enter email and password',
              style: AppTextStyle.heading3.copyWith(
                color: const Color.fromARGB(255, 135, 134, 134),
              ),
            ),
            SizedBox(height: 60),
            _buildphoneInput(
              label: "Phone Number",
               hint: "Input phone number", 
               textcontroller: _phoneController,
                validatortext: "Invalid phone number"),
                 SizedBox(height: 15),
            _buildepasswordInput(
              label: "password",
               hint: "Inter password", 
               textcontroller: _passController, 
               validatortext:'Password must be 6 charector',
            ),
            SizedBox(height: 20,width: 20,),
            BlocBuilder<AuthBloc,AuthStae>(
            builder: (context,state){
              if(state is AuthLoadin){
                return Center(child: CircularProgressIndicator(),);
              }
            return ElevatedButton(
              onPressed: () {
                if (_formkey.currentState!.validate()) {
                  context.read<AuthBloc>().add(
                    LoginEvent(
                      phone: _phoneController.text.trim(),
                      password: _passController.text.trim(),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primary,
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: Text(
                'Login',
                style: AppTextStyle.heading2.copyWith(color: Colors.white),
              ),
            );

            }),
          ],
        ),
      ),
    );
  }

  Widget _buildepasswordInput({
    required String label,
    required String hint ,
    required TextEditingController textcontroller,
    required String validatortext,
    TextInputType keyboardType=TextInputType.text
    }){
      return TextFormField(
        controller: textcontroller,
        keyboardType: keyboardType,
        obscureText: ishintpassword,
         decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyle.smallgrey,
            border: UnderlineInputBorder(),
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  ishintpassword = !ishintpassword;
                });
              },
              icon: Icon(
                ishintpassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            ),
          ),
            validator: (value) {
            if (value == null || value.isEmpty) {
              return validatortext;
            }
            return null;
          },
      );
  }
    Widget _buildphoneInput({
    required String label,
    required String hint ,
    required TextEditingController textcontroller,
    required String validatortext,
    TextInputType keyboardType=TextInputType.text
    }){
      return TextFormField(
        controller: textcontroller,
        keyboardType: keyboardType,
         decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyle.smallgrey,
            border: UnderlineInputBorder(),
           
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return validatortext;
            }
            return null;
          },
      );
      
  }
  
}