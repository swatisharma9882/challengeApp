import 'package:get/get.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:video_player/video_player.dart';

class OnBoardScreenController extends GetxController {
  late VideoPlayerController videoController;
  var isInitialized = false.obs;

  @override
  void onInit() {
    super.onInit();

    videoController = VideoPlayerController.asset(AppImages.onBoardVideo)
      ..initialize().then((_) {
        videoController
          ..setLooping(true)
          ..setVolume(0.0)
          ..play();
        isInitialized.value = true;
      });
  }

  @override
  void onClose() {
    videoController.dispose();
    super.onClose();
  }
}


