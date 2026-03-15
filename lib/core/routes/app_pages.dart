import 'package:get/get.dart';
import 'app_routes.dart';
import '../../features/auth/presentation/pages/onboarding_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/goal/presentation/pages/home_page.dart';
import '../../features/circle/presentation/pages/circle_feed_page.dart';
import '../../features/goal/presentation/pages/create_goal_page.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.ONBOARDING,
      page: () => const OnboardingPage(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginPage(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Routes.HOME,
      page: () => const HomePage(),
    ),
    GetPage(
      name: Routes.CIRCLE_FEED,
      page: () => const CircleFeedPage(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Routes.CREATE_GOAL,
      page: () => const CreateGoalPage(),
      transition: Transition.downToUp,
    )
  ];
}
