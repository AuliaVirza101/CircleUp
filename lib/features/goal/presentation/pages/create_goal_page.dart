import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import 'controllers/create_goal_controller.dart';

class CreateGoalPage extends StatelessWidget {
  const CreateGoalPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CreateGoalController());
    final TextEditingController textEditingController = TextEditingController();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('New Goal', style: TextStyle(color: AppColors.textPrimary)),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Mascot Header
              Row(
                children: [
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.surface,
                      border: Border.all(color: AppColors.primaryLight, width: 3),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/mascot.png'),
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      "Tell Nano your goal, and I'll break it down for you!",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Input Field
              TextField(
                controller: textEditingController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: "E.g., I want to learn Flutter app development in 8 weeks",
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: AppColors.grey200),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: AppColors.grey200), // Updated to BorderSide
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.primary, width: 2), // Updated to BorderSide and added const
                  ),
                  contentPadding: const EdgeInsets.all(20), // Added const
                ),
              ), // Removed the extra const here which was causing issues previously if it existed
              const SizedBox(height: 24), // Added const

              // Generate Button
              Obx(() => SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon( // No const here since expression depends on runtime if it were
                  onPressed: controller.isLoading.value 
                    ? null 
                    : () => controller.generateWithNano(textEditingController.text),
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text("Generate with Nano AI"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              )),
              
              const SizedBox(height: 32),

              // Generated Milestones Results
              Obx(() {
                if (controller.generatedMilestones.isEmpty && !controller.isLoading.value) {
                  return const SizedBox();
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Suggested Milestones",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 16),
                    
                    ...controller.generatedMilestones.map((milestone) => Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.primaryLight),
                        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.check_circle_outline, color: AppColors.accentGreen),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(milestone, style: const TextStyle(fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                    )).toList(),

                    if (controller.isLoading.value)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Center(
                          child: Column(
                            children: [
                              const CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary)),
                              const SizedBox(height: 16),
                              Text("Nano is thinking...", style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                      
                    if (controller.generatedMilestones.isNotEmpty && !controller.isLoading.value)
                      Padding(
                        padding: const EdgeInsets.only(top: 24),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: controller.saveGoal,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.textPrimary,
                              foregroundColor: AppColors.surface,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            child: const Text("Save these Milestones"),
                          ),
                        ),
                      )
                  ],
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}
