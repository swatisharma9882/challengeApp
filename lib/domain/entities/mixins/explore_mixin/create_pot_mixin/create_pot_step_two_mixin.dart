import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:sworn_app/app/modules/create_pod_screen/views/create_pod_step_3_screen_view.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/core/utils/route_manager.dart';

mixin CreatePotStepTwoMixin  {
  final durationController = TextEditingController();
  final durationFocusNode = FocusNode();
  final buyAmountController = TextEditingController();
  final buyAmountFocusNode = FocusNode();
  final minParticipantsController = TextEditingController();
  final minParticipantsFocusNode = FocusNode();
  final maxParticipantsController = TextEditingController();
  final maxParticipantsFocusNode = FocusNode();
  final startDateController = TextEditingController();
  final startDateFocusNode = FocusNode();

  final isLoading = false.obs;

  final stepTwoFormKey = GlobalKey<FormState>();


  RxString selectedPayoutStructure = 'performance'.obs;

  void changeValue(String value) {
    selectedPayoutStructure.value = value;
  }

  selectDate (BuildContext context) async{
    FocusScope.of(context).requestFocus(FocusNode());

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Colors.orange,
              onPrimary: Colors.white,
              surface: Colors.black,
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      print('datse $pickedDate');
      startDateController.text =
      "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
    }
  }

  void setStepTwoParams() {
    if (!stepTwoFormKey.currentState!.validate()) {
      print('jhj');
      return;
    }



    Get.to(() => CreatePodStepThreeScreenView())?.then((result) {
      AppLogger.instance.e('hdjrhfkrejhf');
      AppLogger.instance.e(result);
      if (result == true) {
        Get.back(result: true);
      }
    });
  }

  double calculatePerWinner() {
    final int maxParticipants = int.tryParse(maxParticipantsController.text) ?? 0;
    final double buyAmount = double.tryParse(buyAmountController.text) ?? 0;

    return maxParticipants > 0 ? (buyAmount / maxParticipants) : 0;
  }



}
