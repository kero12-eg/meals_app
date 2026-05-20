import 'package:flutter/material.dart';
import 'package:meals_app/Core/Styling/app_color.dart';
import 'package:meals_app/Core/Styling/app_style.dart';

class AppTheme {
  static ThemeData get lightcolor => ThemeData(
        primaryColor: AppColor.primaryColor,
        scaffoldBackgroundColor: Colors.white,
        textTheme: TextTheme(
          titleLarge: AppStyle.headlinestyle,
          titleMedium: AppStyle.interw50018black,
        ),
        buttonTheme: const ButtonThemeData(
          buttonColor: AppColor.primaryColor,
          disabledColor: AppColor.Greycolor,
          textTheme: ButtonTextTheme.primary,
        ),
      );
}
