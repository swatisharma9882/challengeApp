import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/model/request_model/create_pot_request.dart';
import 'package:sworn_app/data/model/response_model/success_response_model.dart';
import 'package:sworn_app/domain/repositories/create_pot_repository.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';

mixin CreatePotStepThreeMixin {
  RxList<TextEditingController> rulesControllers = <TextEditingController>[].obs;
  var isChecked = false.obs;

  final createPotRepo = Get.find<CreatePotRepository>();
  final RxBool isLoading = false.obs;

  final stepThreeFormKey = GlobalKey<FormState>();


  Future<void> createPot(CreatePotRequest request) async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      // Validate rules
      if (request.rules.isEmpty) {
        SnackBarUtil.showError('Please add at least one rule.');
        return;
      }

      // Validate image
      if (request.image == null || request.image!.isEmpty) {
        SnackBarUtil.showError('Please select an image.');
        return;
      }

      print("All rules: $request");

      var result = await createPotRepo.createChallengePod(request);

      if (result is ApiSuccess<SuccessResponseModel>) {
        SnackBarUtil.showSuccess(result.data.message ?? '');

        Get.offNamed(Routes.CHALLENGE_POT_SCREEN);
        // RouteManager.clearAndNavigateWidget(ChallengePodsWidget());
      } else if (result is ApiFailure<SuccessResponseModel>) {
        SnackBarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackBarUtil.showError('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }



  void initRules() {
    rulesControllers.add(TextEditingController());
  }

  void addRule() {
    rulesControllers.add(TextEditingController());
  }

  void removeRule(int index) {
    if (rulesControllers.length > 1) {
      rulesControllers.removeAt(index);
    }
  }

  void disposeRules() {
    for (var c in rulesControllers) {
      c.dispose();
    }
  }

  List<String> getRules() {
    return rulesControllers.map((c) => c.text.trim()).where((text) => text.isNotEmpty).toList();
  }

  final ImagePicker picker = ImagePicker();
  final Rx<File?> selectedMedia = Rx<File?>(null);

  Future<void> pickPhoto() async {
    final XFile? photo = await picker.pickImage(source: ImageSource.gallery);
    if (photo != null) selectedMedia.value = File(photo.path);
  }
}
