import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meals_app/Core/Styling/app_color.dart';

class AppStyle {
  static TextStyle get onboardingheadlinestyle => GoogleFonts.inter(
    fontSize: 32.sp,
    fontWeight: FontWeight.w600,
    color: AppColor.TextColor,
  );
   
  static TextStyle get onboardingSecondarylinestyle => GoogleFonts.inter(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColor.TextColor,
  );

  static TextStyle get headlinestyle => GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: AppColor.blackcolor,
  );

  static TextStyle get interw50012gray => GoogleFonts.inter(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: AppColor.GrayHome,
  );

  static TextStyle get interw50018black => GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: AppColor.blackcolor,
  );
   static TextStyle get interw40012grey => GoogleFonts.inter(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    color: AppColor.greyColor,
  );
}
