import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meals_app/Core/Routing/router_gen.dart';
import 'package:meals_app/Core/Styling/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final bool isOnboardingSeen = prefs.getBool('isOnboardingSeen') ?? false;
  await prefs.setBool('isOnboardingSeen', true);
  runApp(MyApp(isOnboardingSeen: isOnboardingSeen));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.isOnboardingSeen});
  final bool isOnboardingSeen;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (ctx, child) {
        return MaterialApp.router(
          routerConfig: RouterGen.router(isOnboardingSeen),
          debugShowCheckedModeBanner: false,
          title: 'Meals App',

          theme: AppTheme.lightcolor,
        );
      },
    );
  }
}
