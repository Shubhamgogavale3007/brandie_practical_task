import 'package:brandie_app/controllers/edit_caption_controller.dart';
import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';

class AppBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<EditCaptionController>(() => EditCaptionController());
  }
}
