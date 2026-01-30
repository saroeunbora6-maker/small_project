import 'package:flutter/material.dart';
import 'package:project_small_app/core/theme/app_color.dart';

class AppTextStyle {
   static TextStyle heading1=TextStyle(
    fontSize: 35,
    color: AppColor.text_color,
    fontWeight: FontWeight.bold
   );
   static TextStyle heading2=TextStyle(
    fontSize: 22,
    color: AppColor.text_color,
    fontWeight: FontWeight.w400,
   );
   static TextStyle heading3=TextStyle(
    fontSize: 18,
    color: AppColor.ternirt,
    fontWeight: FontWeight.w400,
   );
   static TextStyle title=TextStyle(
    fontSize: 18,
    color: AppColor.text_color_title,
    fontWeight: FontWeight.w400
   );
   static TextStyle smallgrey=TextStyle(
    fontSize: 14,
    color: AppColor.text_color_grey,
    fontWeight: FontWeight.w400
   );
}