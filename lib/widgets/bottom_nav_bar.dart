import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_images.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.blackColor,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, AppImages.rocket),
          _buildNavItem(1, AppImages.search),
          _buildNavItem(2, AppImages.home),
          _buildNavItem(3, AppImages.message),
          _buildNavItem(4, AppImages.profile),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, String image) {
    final isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      child: Image.asset(
        image,
        height: 30,
        width: 30,
        color: isSelected ? Colors.white : Colors.white60,
      ),
    );
  }
}
