import 'package:go_router/go_router.dart';
import 'package:meals_app/Core/DB/task_model.dart';
import 'package:meals_app/Core/Routing/App_Routes.dart';
import 'package:meals_app/Feature/AddMealScreen/AddMealScreen.dart';
import 'package:meals_app/Feature/DetailsScreen/DetailsScreen.dart';
import 'package:meals_app/Feature/MainScreen/MainScreen.dart';
import 'package:meals_app/Feature/OnBoardingScreen/OnBoardingScreen.dart';

class RouterGen {
  static GoRouter router(bool isOnboardingSeen) {
    return GoRouter(
      initialLocation: isOnboardingSeen ? AppRoutes.main : AppRoutes.onboarding,
      routes: [
        GoRoute(
          path: AppRoutes.onboarding,
          name: AppRoutes.onboarding,
          builder: (context, state) => const Onboardingscreen(),
        ),
        GoRoute(
          path: AppRoutes.main,
          name: AppRoutes.main,
          builder: (context, state) => const Mainscreen(),
        ),
        GoRoute(
          path: AppRoutes.addmeal,
          name: AppRoutes.addmeal,
          builder: (context, state) => const Addmealscreen(),
        ),
        GoRoute(
          path: AppRoutes.deditmeal,
          name: AppRoutes.deditmeal,
          builder: (context, state) {
            final task = state.extra as TaskModel;
            return Detailsscreen(meal: task);
          },
        ),
      ],
    );
  }
}
