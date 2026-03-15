import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import 'controllers/circle_controller.dart';

class CircleFeedPage extends StatelessWidget {
  const CircleFeedPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CircleController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Obx(() => Text(controller.circleName.value)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Members Strip View
            Container(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              color: AppColors.surface,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Circle Members", style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
                  const SizedBox(height: 16),
                  Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: controller.members.map((member) => _buildMemberAvatar(member, controller)).toList(),
                  )),
                ],
              ),
            ),
            
            // Feed Activity
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  const Text(
                    "Activity Feed",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 16),
                  Obx(() => Column(
                    children: controller.feedEvents.map((event) => _buildFeedItem(event)).toList(),
                  ))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildMemberAvatar(dynamic member, CircleController controller) {
    final isCheckedIn = member["checked_in_today"];
    return GestureDetector(
      onTap: () {
        if (!isCheckedIn) {
          controller.sendNudge(member["name"]);
        }
      },
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: AppColors.grey200,
                child: Text(
                  member["avatar"],
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.textPrimary),
                ),
              ),
              if (isCheckedIn)
                Positioned(
                  bottom: -2,
                  right: -2,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.accentGreen,
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 2)],
                    ),
                    child: const Icon(Icons.check, size: 12, color: Colors.white),
                  ),
                )
              else 
                Positioned(
                  bottom: -2,
                  right: -2,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.accentCutePink,
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 2)],
                    ),
                    child: const Icon(Icons.local_fire_department, size: 12, color: Colors.white),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(member["name"], style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
          Text("${member["streak"]} days 🔥", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.deepOrange)),
        ],
      ),
    );
  }

  Widget _buildFeedItem(dynamic event) {
    bool isMilestone = event["type"] == "milestone";
    
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: isMilestone ? AppColors.primaryLight : AppColors.grey200,
            radius: 20,
            child: Text(event["avatar"], style: const TextStyle(color: AppColors.textPrimary)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: AppColors.textPrimary, fontSize: 15, fontFamily: 'Nunito', height: 1.4),
                    children: [
                      TextSpan(text: "${event["user"]} ", style: const TextStyle(fontWeight: FontWeight.bold)),
                      TextSpan(text: event["message"]),
                    ]
                  ),
                ),
                const SizedBox(height: 4),
                Text(event["time"], style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                
                if (isMilestone)
                  Container(
                    margin: const EdgeInsets.top(12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("🎉 Amazing job! Keep it up! 🎉", style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                      ],
                    ),
                  )
              ],
            ),
          )
        ],
      ),
    );
  }
}
