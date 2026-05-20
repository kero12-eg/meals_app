import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meals_app/Core/Routing/App_Routes.dart';
import 'package:meals_app/Core/Styling/Widgets/Spacing.dart';
import 'package:meals_app/Core/Styling/app_assets.dart';
import 'package:meals_app/Core/Styling/app_color.dart';
import 'package:meals_app/Core/Styling/app_style.dart';
import 'package:meals_app/Feature/OnBoardingScreen/Widgets/CustomContent.dart';
import 'package:meals_app/Feature/OnBoardingScreen/Widgets/DotsIndicator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Crasoulslider extends StatefulWidget {
  const Crasoulslider({super.key});

  @override
  State<Crasoulslider> createState() => _CrasoulsliderState();
}

class _CrasoulsliderState extends State<Crasoulslider> {
  int position = 0;
  Future<void> goToMain() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  await prefs.setBool('isOnboardingSeen', true);

  if (!mounted) return;

  context.goNamed(AppRoutes.main);
}
  final CarouselSliderController controller = CarouselSliderController();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          carouselController: controller,
          items: [
            Customcontent(
              title: 'Save Your Meals Ingredients',
              subtitle:
                  'Add Your Meals and its Ingredients and we will save it for you',
            ),
            Customcontent(
              title: 'Use Our App The Best Choice',
              subtitle: 'the best choice for your kitchen do not hesitate',
            ),
            Customcontent(
              title: ' Our App Your Ultimate Choice',
              subtitle:
                  'All the best restaurants and their top menus are ready for you',
            ),
          ],
          options: CarouselOptions(
            height: 300,
            aspectRatio: 16 / 9,
            viewportFraction: 1,
            initialPage: 0,
            enableInfiniteScroll: false,
            reverse: false,
            autoPlay: false,
            autoPlayInterval: Duration(seconds: 3),
            autoPlayAnimationDuration: Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
            enlargeCenterPage: false,
            enlargeFactor: 0.5,
            onPageChanged: (index, reason) => setState(() => position = index),
            scrollDirection: Axis.horizontal,
          ),
        ),
        Dotsindicator(
          position: position,
          onTap: (index) => controller.animateToPage(index),
        ),
        Spacing(height: 36.h,),
        position < 2
            ? Row(
                children: [
                  TextButton(
                    onPressed: () {
                      goToMain();
                    },
                    child: Text(
                      'Skip',
                      style: AppStyle.onboardingSecondarylinestyle,
                    ),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        position++;
                        controller.animateToPage(position);
                      });
                    },
                    child: Text(
                      'Next',
                      style: AppStyle.onboardingSecondarylinestyle,
                    ),
                  ),
                ],
              )
            : SizedBox(
              width: 62.w,
              height: 62.h,
              child: IconButton(
                  onPressed: () {
                    goToMain();
                  },
                  icon: Image.asset(
                    AppAssets.arrow,
                    color: AppColor.primaryColor,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColor.whitecolor,),
                ),
            ),
      ],
    );
  }
}
