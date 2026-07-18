import 'package:brandie_app/controllers/edit_caption_controller.dart';
import 'package:brandie_app/core/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditCaptionScreen extends GetView<EditCaptionController> {
  const EditCaptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close, color: AppColors.blackColor),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Edit Caption',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blackColor,
                        ),
                      ),
                    ),
                  ),
                  Obx(
                    () => ElevatedButton(
                      onPressed: () => controller.save(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: controller.hasChanges
                            ? AppColors.greenColor
                            : const Color(0xFFE0F2E9),
                        foregroundColor: AppColors.whiteColor,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                      ),
                      child: const Text(
                        'Save',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: controller.textController,
                  maxLines: null,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.blackColor,
                    height: 1.5,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Enter caption...',
                  ),
                  autofocus: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
