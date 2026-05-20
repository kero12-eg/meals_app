import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meals_app/Core/Styling/Widgets/Spacing.dart';
import 'package:meals_app/Core/Styling/app_style.dart';

class Customcontent extends StatelessWidget {
  const Customcontent({super.key, this.title, this.subtitle});
  final String? title;
  final String? subtitle;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 311.w,
      height: 450.h,
      child: Column(
        mainAxisAlignment: .start,
        crossAxisAlignment: .center,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 30.h),
            child: Text(
              title ?? "Save Your Meals Ingredients",
              textAlign: TextAlign.center,
              style: AppStyle.onboardingheadlinestyle.copyWith(),
            ),
          ),
          Spacing(height: 2.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 38.w),
            child: Text(
              subtitle ??
                  "Add Your Meals and its Ingredients and we will save it for you",
              textAlign: TextAlign.center,
              style: AppStyle.onboardingSecondarylinestyle,
            ),
          ),
        ],
      ),
    );
  }
}
