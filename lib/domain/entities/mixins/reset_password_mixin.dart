import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/sign_in_screen/views/widgets/verify_code_widget.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/model/request_model/reset_password_request.dart';
import 'package:sworn_app/data/model/response_model/success_response_model.dart';
import 'package:sworn_app/domain/repositories/auth_repository.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';

mixin ResetPasswordMixinController {

  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final newPasswordFocusNode = FocusNode();
  final confirmPasswordFocusNode = FocusNode();

  final isLoading = false.obs;

  final authRepo = Get.find<AuthRepository>();
  final Rxn<SuccessResponseModel> successResponseModel = Rxn();
  final resetPasswordFormKey = GlobalKey<FormState>();


  Future<void> resetPassword() async {
    if (isLoading.value) return;

    try {
      if (resetPasswordFormKey.currentState?.validate() ?? false) {
        isLoading.value = true;
        ResetPasswordRequest request = ResetPasswordRequest(newPassword: newPasswordController.text);

        var result =await authRepo.resetNewPassword(request);
        if (result is ApiSuccess<SuccessResponseModel>) {
          successResponseModel.value = result.data;
          SnackBarUtil.showSuccess(result.data.message??'');
          Get.offNamed(Routes.SIGN_IN_SCREEN);
        } else if (result is ApiFailure<SuccessResponseModel>) {
          SnackBarUtil.showError(result.error.message);
        }
      }

    } catch (e) {
      await Future.delayed(Duration.zero);
      SnackBarUtil.showError(' Error: $e');
    } finally {
      isLoading.value = false;
    }
  }


  void resetPasswordClearFields() {
    newPasswordController.clear();
    confirmPasswordController.clear();

  }




}