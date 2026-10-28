import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meals_app/Core/Routing/App_Routes.dart';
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
  static const int _pageCount = 3;

  int position = 0;
  final CarouselSliderController controller = CarouselSliderController();

  Future<void> goToMain() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isOnboardingSeen', true);

    if (!mounted) return;
    context.goNamed(AppRoutes.main);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double carouselHeight = constraints.maxHeight * 0.78;

        return Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            SizedBox(
              height: carouselHeight,
              child: CarouselSlider(
                carouselController: controller,
                items: const [
                  Customcontent(
                    title: 'Save Your Meals Ingredients',
                    subtitle:
                        'Add Your Meals and its Ingredients and we will save it for you',
                  ),
                  Customcontent(
                    title: 'Use Our App The Best Choice',
                    subtitle:
                        'the best choice for your kitchen do not hesitate',
                  ),
                  Customcontent(
                    title: 'Our App Your Ultimate Choice',
                    subtitle:
                        'All the best restaurants and their top menus are ready for you',
                  ),
                ],
                options: CarouselOptions(
                  height: carouselHeight,
                  aspectRatio: 16 / 9,
                  viewportFraction: 1,
                  initialPage: 0,
                  enableInfiniteScroll: false,
                  reverse: false,
                  autoPlay: false,
                  enlargeCenterPage: false,
                  onPageChanged: (index, reason) {
                    setState(() => position = index);
                  },
                  scrollDirection: Axis.horizontal,
                ),
              ),
            ),
            SizedBox(height: 6.h),
            Dotsindicator(
              position: position,
              onTap: (index) => controller.animateToPage(index),
            ),
            SizedBox(height: 3.h),
            SizedBox(
              height: 48.h,
              child: position < _pageCount - 1
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 18.w),
                      child: Row(
                        children: [
                          TextButton(
                            onPressed: goToMain,
                            style: TextButton.styleFrom(
                              minimumSize: Size(0, 44.h),
                              padding: EdgeInsets.symmetric(horizontal: 8.w),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              'Skip',
                              style: AppStyle.onboardingSecondarylinestyle,
                            ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () {
                              final nextPage = position + 1;
                              controller.animateToPage(nextPage);
                              setState(() => position = nextPage);
                            },
                            style: TextButton.styleFrom(
                              minimumSize: Size(0, 44.h),
                              padding: EdgeInsets.symmetric(horizontal: 8.w),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              'Next',
                              style: AppStyle.onboardingSecondarylinestyle,
                            ),
                          ),
                        ],
                      ),
                    )
                  : Center(
                      child: SizedBox(
                        width: 48.w,
                        height: 48.h,
                        child: IconButton(
                          onPressed: goToMain,
                          padding: EdgeInsets.all(10.r),
                          icon: Image.asset(
                            AppAssets.arrow,
                            color: AppColor.primaryColor,
                            fit: BoxFit.contain,
                          ),
                          style: IconButton.styleFrom(
                            backgroundColor: AppColor.whitecolor,
                          ),
                        ),
                      ),
                    ),
            ),
            SizedBox(height: 8.h),
          ],
        );
      },
    );
  }
}
