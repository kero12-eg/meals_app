import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meals_app/Core/DB/db_helper.dart';
import 'package:meals_app/Core/DB/task_model.dart';
import 'package:meals_app/Core/Routing/App_Routes.dart';
import 'package:meals_app/Core/Styling/Widgets/Spacing.dart';
import 'package:meals_app/Core/Styling/app_assets.dart';
import 'package:meals_app/Core/Styling/app_color.dart';
import 'package:meals_app/Core/Styling/app_style.dart';

class Mainscreen extends StatefulWidget {
  const Mainscreen({super.key});

  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  final DbHelper dbHelper = DbHelper.instance;
 
  late Future<List<TaskModel>> mealsFuture;

  @override
  void initState() {
    super.initState();
    mealsFuture = dbHelper.getTask();
  }

  void refreshMeals() {
    setState(() {
      mealsFuture = dbHelper.getTask();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.asset(AppAssets.mainlogo),
              Positioned(
                left: 43.w,
                right: 0,
                top: 64.h,
                child: SizedBox(
                  width: 272.w,
                  height: 120.h,
                  child: Text(
                    "Welcome Add A New Recipe",
                    style: AppStyle.onboardingheadlinestyle,
                  ),
                ),
              ),
            ],
          ),

          Spacing(height: 25.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.5.w),
            child: Text(
              "Your Food",
              style: AppStyle.headlinestyle,
            ),
          ),

          Spacing(height: 25.h),

          Expanded(
            child: FutureBuilder<List<TaskModel>>(
              future: mealsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text(snapshot.error.toString()),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text("No Data"),
                  );
                }

                final meals = snapshot.data!;

                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.5.w),
                  child: GridView.builder(
                    itemCount: meals.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 22.w,
                      mainAxisSpacing: 44.h,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (context, index) {
                      final TaskModel meal = meals[index];

                      return InkWell(
                        onTap: (){
                          context.pushNamed(AppRoutes.deditmeal, extra: meal);
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.network(
                              meal.imageurl ?? '',
                              height: 106.h,
                              width: 137.w,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  height: 106.h,
                                  width: 137.w,
                                  color: Colors.grey.shade300,
                                  child: const Icon(Icons.broken_image),
                                );
                              },
                            ),
                        
                            Spacing(height: 8.h),
                        
                            Text(
                              meal.title ?? '',
                              style: AppStyle.headlinestyle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                        
                            Spacing(height: 6.h),
                        
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: AppColor.primaryColor,
                                  size: 18.sp,
                                ),
                        
                                Spacing(width: 3.w),
                        
                                Text(
                                  meal.rate?.toString() ?? '0.0',
                                  style: AppStyle.headlinestyle,
                                ),
                        
                                Spacing(width: 20.w),
                        
                                Icon(
                                  Icons.timer,
                                  color: AppColor.primaryColor,
                                  size: 18.sp,
                                ),
                        
                                Spacing(width: 3.w),
                        
                                Expanded(
                                  child: Text(
                                    meal.time ?? '',
                                    style: AppStyle.headlinestyle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),

          Row(
            children: [
              const Spacer(),
              FloatingActionButton(
                onPressed: () async {
                  final result = await context.pushNamed(AppRoutes.addmeal);

                  if (result == true) {
                    refreshMeals();
                  }
                },
                backgroundColor: AppColor.whitecolor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100.r),
                  side: BorderSide(color: AppColor.primaryColor),
                ),
                child: Icon(
                  Icons.add,
                  color: AppColor.primaryColor,
                ),
              ),
              Spacing(width: 15.w),
            ],
          ),

          Spacing(height: 10.h),
        ],
      ),
    );
  }
}