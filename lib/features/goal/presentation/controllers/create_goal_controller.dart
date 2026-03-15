import 'package:get/get.dart';

class CreateGoalController extends GetxController {
  final isLoading = false.obs;
  final generatedMilestones = <String>[].obs;
  final textController = ''.obs;

  void generateWithNano(String goalString) {
    if (goalString.isEmpty) return;
    
    isLoading.value = true;
    generatedMilestones.clear();

    // Fake Gemini API streaming effect
    Future.delayed(const Duration(seconds: 1), () {
      generatedMilestones.add("Week 1: Setup Development Environment & Dart Basics");
    });
    Future.delayed(const Duration(milliseconds: 1800), () {
      generatedMilestones.add("Week 2: Clean Architecture & State Management (GetX)");
    });
    Future.delayed(const Duration(milliseconds: 2500), () {
      generatedMilestones.add("Week 3: Build Home Page and Firebase Auth Integration");
      isLoading.value = false;
    });
  }

  void saveGoal() {
    Get.back();
    Get.snackbar(
      "Goal Created! 🎯",
      "Nano has successfully added your sub-goals.",
      snackPosition: SnackPosition.TOP,
    );
  }
}
