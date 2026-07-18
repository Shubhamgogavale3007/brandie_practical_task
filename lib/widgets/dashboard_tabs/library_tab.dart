import 'package:flutter/material.dart';

import '../../core/app_colors.dart';

class LibraryTab extends StatelessWidget {
  const LibraryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Library Content',
        style: TextStyle(fontSize: 18, color: AppColors.darkGreyColor),
      ),
    );
  }
}
