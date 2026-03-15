import 'package:get/get.dart';
import 'app_routes.dart';
import '../../features/auth/presentation/pages/onboarding_page.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.ONBOARDING,
      page: () => const OnboardingPage(),
      transition: Transition.fadeIn,
    ),
    // Setup for login page that will be created next
    GetPage(
      name: Routes.LOGIN,
      page: () => const Placeholder(), // Will replace later
      transition: Transition.rightToLeft,
    )
  ];
}
