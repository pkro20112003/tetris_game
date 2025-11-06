import 'dart:async';

import 'package:get/get.dart';

class HomeController extends GetxController {
  bool isVisible = false;
  @override
  void onInit() {
    visibleNextButton();
    super.onInit();
  }

  void visibleNextButton() {
    Timer(Duration(seconds: 5), () {
      isVisible = true;
      update();
    });
  }
}
