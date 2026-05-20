import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meals_app/Core/Styling/app_color.dart';

class Dotsindicator extends StatelessWidget {
  const Dotsindicator({super.key, required this.position, this.onTap});
  final int position;
final void Function(int)? onTap;
  @override
  Widget build(BuildContext context) {
    return DotsIndicator(
      dotsCount: 3,
      position: position.toDouble(),
      onTap: onTap,
      decorator: DotsDecorator(
        color: Colors.grey,
        activeColor: AppColor.whitecolor,
        size: Size(24.w, 6.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100.sp),
        ),
        activeSize: Size(24.w, 6.w),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100.sp),
        ),
      ),
    );
  }
}
