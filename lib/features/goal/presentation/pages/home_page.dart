import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import 'controllers/goal_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GoalController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 32),
              
              const Text(
                "Today's Action Plan",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 16),
              _buildTodayCheckins(controller),
              
              const SizedBox(height: 32),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Your Active Goals",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textSecondary),
                ],
              ),
              const SizedBox(height: 16),
              _buildActiveGoals(controller),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed(Routes.CREATE_GOAL),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textPrimary,
        elevation: 4,
        icon: const Icon(Icons.add),
        label: const Text("New Goal", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text('CircleUp'),
      actions: [
        IconButton(
          icon: const Icon(Icons.group_rounded),
          color: AppColors.primaryDark,
          onPressed: () => Get.toNamed(Routes.CIRCLE_FEED),
        ),
        const Padding(
          padding: EdgeInsets.only(right: 24, left: 8),
          child: CircleAvatar(
            backgroundColor: AppColors.primaryLight,
            radius: 18,
            child: Text("BM", style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold, fontSize: 14)),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.primary.withOpacity(0.5), width: 2),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Keep it up, Bima! 🌟",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 8),
                const Text(
                  "You have 2 pending check-ins today. Let's conquer them!",
                  style: TextStyle(fontSize: 14, color: AppColors.textPrimary, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Mini mascot illustration could go here
          Container(
            height: 60,
            width: 60,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              image: DecorationImage(
                image: AssetImage('assets/images/mascot.png'),
                fit: BoxFit.scaleDown,
              )
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTodayCheckins(GoalController controller) {
    return Obx(() => Column(
      children: controller.todayCheckins.asMap().entries.map((entry) {
        final index = entry.key;
        final checkin = entry.value;
        final isDone = checkin["status"] == "done";

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 2))],
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: GestureDetector(
              onTap: () => controller.showCheckinModal(index),
              child: Container(
                height: 32,
                width: 32,
                decoration: BoxDecoration(
                  color: isDone ? AppColors.accentGreen : AppColors.surface,
                  border: Border.all(
                    color: isDone ? AppColors.accentGreen : AppColors.grey300, 
                    width: 2
                  ),
                  shape: BoxShape.circle,
                ),
                child: isDone ? const Icon(Icons.check, color: AppColors.surface, size: 20) : null,
              ),
            ),
            title: Text(
              checkin["title"]!,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isDone ? AppColors.textSecondary : AppColors.textPrimary,
                decoration: isDone ? TextDecoration.lineThrough : null,
              ),
            ),
            subtitle: Text(
              checkin["goal"]!,
              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          ),
        );
      }).toList(),
    ));
  }

  Widget _buildActiveGoals(GoalController controller) {
    return Obx(() => Column(
      children: controller.activeGoals.map((goal) {
        final isYellow = goal["color"] == "yellow";
        final accentColor = isYellow ? AppColors.primary : AppColors.accentCutePink;
        final bgColor = isYellow ? AppColors.primaryLight : AppColors.accentCutePink.withOpacity(0.1);
        final progress = goal["progress"] as double;

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.grey200),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 2))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      isYellow ? Icons.code_rounded : Icons.menu_book_rounded,
                      color: accentColor,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          goal["title"]!.toString(),
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.local_fire_department_rounded, color: Colors.deepOrange, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              "${goal["streak"]} Day Streak",
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.deepOrange),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Progress",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
                  ),
                  Text(
                    "${goal["milestones_completed"]}/${goal["milestones_total"]} Weeks",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: AppColors.grey200,
                color: accentColor,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              )
            ],
          ),
        );
      }).toList(),
    ));
  }
}
