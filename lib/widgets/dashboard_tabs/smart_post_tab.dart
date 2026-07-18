import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/dashboard_controller.dart';
import '../feed_item.dart';
import '../vertical_dots_indicator.dart';

class SmartPostTab extends GetView<DashboardController> {
  const SmartPostTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Stack(
        children: [
          PageView.builder(
            scrollDirection: Axis.vertical,
            onPageChanged: controller.setFeedIndex,
            itemCount: controller.feedImages.length,
            itemBuilder: (context, index) {
              return FeedItem(
                data: controller.feedImages[index],
                index: index + 1,
                totalCount: controller.feedImages.length,
              );
            },
          ),
          Positioned(
            right: 16,
            top: 0,
            bottom: 0,
            child: Center(
              child: VerticalDotsIndicator(
                currentIndex: controller.currentFeedIndex,
                totalCount: controller.feedImages.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
