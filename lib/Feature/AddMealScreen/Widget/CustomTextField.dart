import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meals_app/Core/Styling/app_color.dart';

class Customtextfield extends StatelessWidget {
  const Customtextfield({
    super.key,
    required this.hintText,
    this.height,
    this.width,
    this.controller,
    this.validator,
    this.maxLines = 1,
    this.keyboardType,
  });

  final String hintText;
  final double? height;
  final double? width;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final int? maxLines;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 327.w,
      height: height ?? 70.h,
      child: TextFormField(
        controller: controller,
        validator: validator,
        maxLines:  maxLines ?? 2,
        keyboardType: keyboardType,
        textAlignVertical: TextAlignVertical.top,
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          hintText: hintText,
          filled: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 14.h,
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: AppColor.primaryColor),
            borderRadius: BorderRadius.circular(8.r),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: AppColor.whitecolor),
            borderRadius: BorderRadius.circular(8.r),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xffFF0000)),
            borderRadius: BorderRadius.circular(8.r),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xffFF0000)),
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ),
    );
  }
}