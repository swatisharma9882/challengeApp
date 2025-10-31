import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/domain/entities/mixins/explore_mixin/create_pot_mixin/create_pot_step_one_mixin.dart';
import 'package:sworn_app/domain/entities/mixins/explore_mixin/create_pot_mixin/create_pot_step_three_mixin.dart';
import 'package:sworn_app/domain/entities/mixins/explore_mixin/create_pot_mixin/create_pot_step_two_mixin.dart';
import 'package:sworn_app/domain/entities/mixins/validation_mixin.dart';

class CreatePodScreenController extends GetxController with ValidationMixin,CreatePotStepOneMixin,CreatePotStepTwoMixin,CreatePotStepThreeMixin {

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      createFirstStepClearFields();
      createSecondStepClearFields();
      getPotCategories();
      initRules();
    });
  }

  @override
  void onClose() {
    disposeRules();
    super.onClose();
  }

}
