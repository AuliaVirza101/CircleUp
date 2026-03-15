import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';

class GoalController extends GetxController {
  final activeGoals = [
    {
      "title": "Learn Flutter in 8 Weeks",
      "progress": 0.45,
      "milestones_completed": 3,
      "milestones_total": 8,
      "streak": 5,
      "color": "yellow"
    },
    {
      "title": "Read 12 Books this year",
      "progress": 0.25,
      "milestones_completed": 3,
      "milestones_total": 12,
      "streak": 12,
      "color": "pink"
    }
  ].obs;

  final todayCheckins = [
    {
      "title": "Watch 2 Flutter Tutorials",
      "status": "pending", // pending, done
      "goal": "Learn Flutter in 8 Weeks"
    },
    {
      "title": "Read 10 pages of Atomic Habits",
      "status": "done",
      "goal": "Read 12 Books this year"
    }
  ].obs;

  void showCheckinModal(int index) {
    // Show dummy implementation for check-in bottomsheet or dialog later
  }

  void goToCreateGoal() {
    // Navigate to create goal mapping
  }
}
