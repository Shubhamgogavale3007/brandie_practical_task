import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class VerticalDotsIndicator extends StatelessWidget {
  final int currentIndex;
  final int totalCount;

  const VerticalDotsIndicator({
    super.key,
    required this.currentIndex,
    required this.totalCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.blackColor.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(totalCount, (index) {
          bool isActive = index == currentIndex;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(vertical: 4),
            height: 10,
            width: 10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive ? AppColors.greenColor : AppColors.whiteColor,
            ),
          );
        }),
      ),
    );
  }
}
