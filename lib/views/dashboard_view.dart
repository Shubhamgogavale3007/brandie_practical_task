import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';
import '../core/app_colors.dart';
import '../widgets/app_loader.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/dashboard_tabs/communities_tab.dart';
import '../widgets/dashboard_tabs/library_tab.dart';
import '../widgets/dashboard_tabs/share_and_win_tab.dart';
import '../widgets/dashboard_tabs/smart_post_tab.dart';
import '../widgets/header.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Obx(
          () => controller.isLoading
              ? const Center(
                  child: AppLoader(size: 80, color: AppColors.greenColor),
                )
              : Column(
                  children: [
                    const Header(),

                    TabBar(
                      controller: controller.tabController,
                      isScrollable: true,
                      splashFactory: NoSplash.splashFactory,

                      tabAlignment: .start,
                      onTap: (index) {
                        HapticFeedback.lightImpact();
                        controller.setTabIndex(index);
                      },
                      tabs: controller.tabs
                          .map((tab) => Tab(text: tab))
                          .toList(),

                      labelStyle: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.greenColor,
                        fontSize: 14,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        color: AppColors.darkGreyColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                      labelPadding: .only(right: 25),
                      padding: .symmetric(horizontal: 16),
                      indicatorPadding: .zero,
                      indicator: UnderlineTabIndicator(
                        borderSide: BorderSide.none,
                      ),
                    ),

                    // Main Content (Tabs)
                    Expanded(
                      child: TabBarView(
                        controller: controller.tabController,
                        children: const [
                          SmartPostTab(),
                          LibraryTab(),
                          CommunitiesTab(),
                          ShareAndWinTab(),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavBar(
          currentIndex: controller.selectedBottomIndex,
          onTap: controller.setBottomIndex,
        ),
      ),
    );
  }
}
