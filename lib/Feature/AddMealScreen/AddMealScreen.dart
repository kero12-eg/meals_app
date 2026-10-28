import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meals_app/Core/DB/db_helper.dart';
import 'package:meals_app/Core/DB/task_model.dart';
import 'package:meals_app/Core/Styling/Widgets/Spacing.dart';
import 'package:meals_app/Core/Styling/app_style.dart';
import 'package:meals_app/Feature/AddMealScreen/Widget/CustomButton.dart';
import 'package:meals_app/Feature/AddMealScreen/Widget/CustomTextField.dart';

class Addmealscreen extends StatefulWidget {
  const Addmealscreen({super.key});

  @override
  State<Addmealscreen> createState() => _AddmealscreenState();
}

class _AddmealscreenState extends State<Addmealscreen> {
  final TextEditingController _Titlecontroller = TextEditingController();
  final TextEditingController _Imagecontroller = TextEditingController();
  final TextEditingController _Ratecontroller = TextEditingController();
  final TextEditingController _Timecontroller = TextEditingController();
  final TextEditingController _Descriptioncontroller = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _Titlecontroller.dispose();
    _Imagecontroller.dispose();
    _Ratecontroller.dispose();
    _Timecontroller.dispose();
    _Descriptioncontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Meal"), centerTitle: true),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Text("Title", style: AppStyle.headlinestyle),
              ),

              Spacing(height: 10.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Customtextfield(
                  hintText: "Enter The Meal Name",
                  controller: _Titlecontroller,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter Valid Title';
                    }
                    return null;
                  },
                ),
              ),

              Spacing(height: 10.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Text("Image", style: AppStyle.headlinestyle),
              ),

              Spacing(height: 10.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Customtextfield(
                  hintText: "Enter The Image Url",
                  controller: _Imagecontroller,
                  height: 92.h,
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter Valid Url';
                    }
                    return null;
                  },
                ),
              ),

              Spacing(height: 10.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Text("Rate", style: AppStyle.headlinestyle),
              ),

              Spacing(height: 10.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Customtextfield(
                  hintText: "Enter The Meal Rate",
                  controller: _Ratecontroller,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter Valid Rate';
                    }
                    return null;
                  },
                ),
              ),

              Spacing(height: 10.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Text("Time", style: AppStyle.headlinestyle),
              ),

              Spacing(height: 10.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Customtextfield(
                  hintText: "Enter The Meal Time",
                  controller: _Timecontroller,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter Valid Time';
                    }
                    return null;
                  },
                ),
              ),

              Spacing(height: 10.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Text("Description", style: AppStyle.headlinestyle),
              ),

              Spacing(height: 10.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Customtextfield(
                  hintText: "Enter The Meal Description",
                  maxLines: 5,
                  height: 116.h,
                  controller: _Descriptioncontroller,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter Valid Description';
                    }
                    return null;
                  },
                ),
              ),

              Spacing(height: 20.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Custombutton(
                  onpressed: () async {
                    if (_formKey.currentState!.validate()) {
                      final dbHelper = DbHelper.instance;

                      await dbHelper.Insertmeal(
                        TaskModel(
                          title: _Titlecontroller.text,
                          imageurl: _Imagecontroller.text,
                          rate: double.parse(_Ratecontroller.text),
                          time: _Timecontroller.text,
                          description: _Descriptioncontroller.text,
                        ),
                      );

                      if (!mounted) return;

                      context.pop(true);
                    }
                  },
                  title: "Add Meal",
                ),
              ),

              Spacing(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }
}
