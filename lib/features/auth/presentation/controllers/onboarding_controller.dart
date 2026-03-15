import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';

class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs;

  final onboardingData = [
    {
      "title": "Set Your Goals with Nano",
      "description": "Tell me what you want to achieve, and I'll break it down into easy, bite-sized weekly milestones!",
    },
    {
      "title": "Accountability Circles",
      "description": "Join a small tribe of 3-5 friends. We hold each other accountable and celebrate tiny wins together.",
    },
    {
      "title": "Humane Streaks",
      "description": "Taking a break? No worries! Our grace days keep your streak alive because balance is key.",
    }
  ];

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void next() {
    if (currentPage.value < onboardingData.length - 1) {
      pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      Get.offAllNamed(Routes.LOGIN);
    }
  }

  void skip() {
    Get.offAllNamed(Routes.LOGIN);
  }
}
