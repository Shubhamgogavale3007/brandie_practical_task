import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditCaptionController extends GetxController {
  late TextEditingController textController;
  late String initialText;

  final _hasChanges = false.obs;
  bool get hasChanges => _hasChanges.value;

  @override
  void onInit() {
    super.onInit();
    initialText = Get.arguments ?? '';
    textController = TextEditingController(text: initialText);
    textController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    _hasChanges.value = textController.text != initialText;
  }

  @override
  void onClose() {
    textController.removeListener(_onTextChanged);
    textController.dispose();
    super.onClose();
  }

  void save() {
    Get.back(result: textController.text);
  }
}
