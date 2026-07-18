import 'package:get/get.dart';

import '../bindings/app_binding.dart';
import '../views/dashboard_view.dart';
import '../views/edit_caption_screen.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final pages = [
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardView(),
      binding: AppBinding(),
    ),
    GetPage(
      name: AppRoutes.editCaption,
      page: () => const EditCaptionScreen(),
      binding: AppBinding(),
    ),
  ];
}
