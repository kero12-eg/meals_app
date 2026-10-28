import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meals_app/Core/Styling/app_style.dart';

class Customcontent extends StatelessWidget {
  const Customcontent({super.key, this.title, this.subtitle});

  final String? title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: 30.w,
              right: 30.w,
              top: 22.h,
              bottom: 18.h,
            ),
            child: Text(
              title ?? 'Save Your Meals Ingredients',
              textAlign: TextAlign.center,
              style: AppStyle.onboardingheadlinestyle,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 38.w),
            child: Text(
              subtitle ??
                  'Add Your Meals and its Ingredients and we will save it for you',
              textAlign: TextAlign.center,
              style: AppStyle.onboardingSecondarylinestyle,
            ),
          ),
        ],
      ),
    );
  }
}
