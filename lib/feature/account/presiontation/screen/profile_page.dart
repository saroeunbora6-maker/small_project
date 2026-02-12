
import 'package:flutter/material.dart';
import 'package:project_small_app/core/routing/app_rout.dart';
import 'package:project_small_app/core/storage/token_storage.dart';
import 'package:project_small_app/core/theme/Text_style.dart';
import 'package:project_small_app/core/theme/app_color.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

TokenStorage tokenStorage = TokenStorage();

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primary,
        title: Text(
          'Profile',
          style: AppTextStyle.heading3.copyWith(color: Colors.white),
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                tokenStorage.clearCache();
                Navigator.pushNamed(context,AppRout.login);
              },
              child: Text('Logout'),
            ),
          ),
        ],
      ),
    );
  }
}