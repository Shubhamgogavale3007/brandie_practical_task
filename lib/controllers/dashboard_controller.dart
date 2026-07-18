import 'package:brandie_app/models/dashboard_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final _isLoading = true.obs;

  bool get isLoading => _isLoading.value;

  final _selectedTabIndex = 0.obs;

  int get selectedTabIndex => _selectedTabIndex.value;

  final _selectedBottomIndex = 2.obs; // Default Home
  int get selectedBottomIndex => _selectedBottomIndex.value;

  final _currentFeedIndex = 0.obs;

  int get currentFeedIndex => _currentFeedIndex.value;

  final RxList<DashboardDataModel> feedImages = <DashboardDataModel>[
    DashboardDataModel(
      imagePath: 'assets/images/image1.png',
      recommendedFrom: 'Bad Habits',
      recommendedBy: 'Ed Sheeran',
      description:
          '💄 Elevate your beauty with the Giordani Gold - Eternal Glow Lipstick SPF 25! This luxurious creamy lipstick doesn\'t just promise rich pigments but brings you the benefits of hyaluronic acid and collagen-boosting peptides too. Pamper your lips with care while enjoying a long-lasting, luminous matte colour.',
      tags: '💋 ✨ #Oriflame #GiordaniGold #LipCareGoals',
      referralCode: 'UK-AMANDA3012',
      referralLink: 'www.oriflame.com/giordani/amanda3012',
    ),
    DashboardDataModel(
      imagePath: 'assets/images/image2.png',
      recommendedBy: 'Unstoppable',
      recommendedFrom: 'Sia',
      description:
          '✨ Experience the elegance of Eclat Amour—a fragrance that captures the essence of romance and sophistication. Let every spritz wrap you in timeless charm and effortless allure. 💕 ',
      tags: '#EclatAmour #TimelessElegance',
      referralCode: 'UK-AMANDA',
      referralLink: 'www.oriflame.com/giordani',
    ),
    DashboardDataModel(
      imagePath: 'assets/images/image1.png',
      recommendedFrom: 'Vogue',
      recommendedBy: 'Madonna',
      description:
          'Unlock the power of bold, beautiful lashes! With WonderLash Mascara, get ultimate length, volume, and definition for a stunning, eye-catching look. One swipe is all it takes! 💖 ',
      tags: '#WonderLash #LashesForDays',
      referralCode: 'UK-AMANDA3012-tester',
      referralLink: 'www.oriflame.com',
    ),
  ].obs;

  final tabs = ['Smart Post', 'Library', 'Communities', 'Share&Win'];

  late TabController tabController;

  void setTabIndex(int index) {
    _selectedTabIndex.value = index;
    tabController.animateTo(index);
  }

  void setBottomIndex(int index) => _selectedBottomIndex.value = index;

  void setFeedIndex(int index) => _currentFeedIndex.value = index;

  void updateCaption(int index, String newCaption) {
    if (index >= 0 && index < feedImages.length) {
      feedImages[index] = feedImages[index].copyWith(description: newCaption);
    }
  }

  void toggleExpansion(int index) {
    if (index >= 0 && index < feedImages.length) {
      feedImages[index] = feedImages[index].copyWith(
        isExpanded: !feedImages[index].isExpanded,
      );
    }
  }

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        _selectedTabIndex.value = tabController.index;
      }
    });

    // Simulate loading
    Future.delayed(const Duration(seconds: 2), () {
      _isLoading.value = false;
    });
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
