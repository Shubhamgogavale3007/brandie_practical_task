import 'package:flutter/material.dart';

import '../../core/app_colors.dart';

class CommunitiesTab extends StatelessWidget {
  const CommunitiesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Communities Content',
        style: TextStyle(fontSize: 18, color: AppColors.darkGreyColor),
      ),
    );
  }
}
