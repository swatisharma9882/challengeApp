import 'package:get/get.dart';

class PotPaymentScreenController extends GetxController {
  //TODO: Implement PotPaymentScreenController


  RxString selectedPayoutMethod = 'card'.obs;
  var isCheckedTerms = false.obs;

  void changeValue(String value) {
    selectedPayoutMethod.value = value;
  }

  final count = 0.obs;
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

  void increment() => count.value++;
}
