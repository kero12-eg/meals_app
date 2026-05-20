import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meals_app/Core/DB/task_model.dart';
import 'package:meals_app/Core/Styling/Widgets/Spacing.dart';
import 'package:meals_app/Core/Styling/app_color.dart';
import 'package:meals_app/Core/Styling/app_style.dart';

class Detailsscreen extends StatelessWidget {
  const Detailsscreen({super.key, required this.meal});
  final TaskModel meal;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: .start,
        children: [
          Stack(
            children: [
              Padding(
                padding: EdgeInsets.all(8.sp),
                child: Image.network(
                  meal.imageurl!,
                  width: 359.w,
                  height: 327.h,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(30.sp),
                child: IconButton(
                  onPressed: () {
                    context.pop();
                  },
                  icon: const Icon(
                    Icons.arrow_back_ios,
                  ),
                ),
              ),
            ],
          ),
          Spacing(height: 16.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Text(
              meal.title!,
              style: AppStyle.headlinestyle,
            ),
          ),
          Spacing(height: 21.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Row(
              children: [
                Icon(
                  Icons.schedule,
                  color: AppColor.primaryColor,),
                Spacing(width: 8.w),
                Text(
                  "${meal.time}",
                  style: AppStyle.interw50012gray,
                ),
                Spacer(),
                Icon(
                  Icons.star,
                  color: AppColor.primaryColor,),
                Spacing(width: 8.w),
                Text(
                  "${meal.rate} Kcal",
                  style: AppStyle.interw50012gray,
                ),
              ],
            ),
          
          ),
          Spacing(height: 53.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  "Description",
                  style: AppStyle.headlinestyle,),
                Spacing(height: 8.h),
                Text(
                  meal.description!,
                  style: AppStyle.interw50012gray,
                )  
              ],
            ),
          )
        ],
      ),
    );
  }
}
