import 'dart:async';
import 'package:get/get.dart';

class SplashScreenController extends GetxController {
  var logoTop = (-200.0).obs;
  var logoLeft = 0.0.obs;
  var textTop = 0.0.obs;
  var opacityLogo = 0.0.obs;
  var opacityText = 0.0.obs;

  var step = 0.obs;

  void startAnimation(double screenHeight) {
    step.value = 1;

    Timer.periodic(const Duration(seconds: 1), (timer) {
      step.value++;

      switch (step.value) {
        case 2:
          logoTop.value = screenHeight / 2 - 105;
          textTop.value = screenHeight / 2 + 25;
          opacityText.value = 1.0;
          break;

        case 3:
          logoTop.value = screenHeight / 2 - 110;
          break;

        case 4:
          opacityLogo.value = 0.0;
          opacityText.value = 0.0;
          break;
        case 5:
        // Orange background expansion can start here in the view
        // Wait for 2 seconds for expansion
          timer.cancel();
          break;

        default:
          break;
      }
    });
  }
}
