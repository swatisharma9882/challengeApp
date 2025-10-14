import 'package:get/get.dart';
import 'package:sworn_app/domain/entities/mixins/explore_mixin/create_pod_mixin/create_pod_step_one_mixin.dart';

class CreatePodScreenController extends GetxController with CreatePodStepOneMixin {
  //TODO: Implement CreatePodScreenController

  RxInt selectedValue = 1.obs;
  var isChecked = false.obs;

  void changeValue(int value) {
    selectedValue.value = value;
  }



  @override
  void onInit() {
    super.onInit();
  }



  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

}
