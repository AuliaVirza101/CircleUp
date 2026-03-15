import 'package:get/get.dart';

class CircleController extends GetxController {
  final circleName = "Flutter Noobs 🚀".obs;
  
  final members = [
    {
      "name": "Bima",
      "avatar": "BM",
      "streak": 5,
      "checked_in_today": true,
      "color": "yellow"
    },
    {
      "name": "Aang",
      "avatar": "AA",
      "streak": 12,
      "checked_in_today": true,
      "color": "blue"
    },
    {
      "name": "Korra",
      "avatar": "KO",
      "streak": 2,
      "checked_in_today": false,
      "color": "pink"
    }
  ].obs;

  final feedEvents = [
    {
      "user": "Aang",
      "avatar": "AA",
      "type": "milestone", // checkin, milestone, celebration
      "message": "just completed milestone 'Build 3 Widgets' for the goal 'Learn Flutter'.",
      "time": "2 hours ago"
    },
    {
      "user": "Bima",
      "avatar": "BM",
      "type": "checkin",
      "message": "checked in: 'Watch 2 Flutter Tutorials'.",
      "time": "5 hours ago"
    },
    {
      "user": "Korra",
      "avatar": "KO",
      "type": "nudge",
      "message": "was nudged by Aang to check in!",
      "time": "1 day ago"
    }
  ].obs;

  void sendNudge(String userName) {
    // Show snackbar 'Nudge sent successfully!'
    Get.snackbar(
      "Nudge Sent! 🔥",
      "$userName has been reminded.",
      snackPosition: SnackPosition.TOP,
    );
  }
}
