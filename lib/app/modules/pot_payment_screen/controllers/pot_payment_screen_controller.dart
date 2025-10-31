import 'package:get/get.dart';

class PotPaymentScreenController extends GetxController {


  RxString selectedPayoutMethod = 'card'.obs;
  var isCheckedTerms = false.obs;

  void changeValue(String value) {
    selectedPayoutMethod.value = value;
  }
}
