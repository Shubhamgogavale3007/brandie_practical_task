import 'package:flutter/material.dart';

import '../../core/app_colors.dart';

class ShareAndWinTab extends StatelessWidget {
  const ShareAndWinTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Share & Win Content',
        style: TextStyle(fontSize: 18, color: AppColors.darkGreyColor),
      ),
    );
  }
}
