import 'package:get/get.dart';

import '../controllers/questions_screen_controller.dart';

class QuestionsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuestionsScreenController>(
      () => QuestionsScreenController(),
    );
  }
}
