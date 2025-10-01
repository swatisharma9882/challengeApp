import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/sign_in_screen/controllers/sign_in_screen_controller.dart';
import 'package:sworn_app/app/modules/sign_in_screen/views/widgets/verify_code_widget.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/datasources/shared_preferences.dart';
import 'package:sworn_app/data/model/request_model/resend_otp_request.dart';
import 'package:sworn_app/data/model/response_model/resend_otp_response.dart';
import 'package:sworn_app/domain/repositories/auth_repository.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';

mixin ForgetPasswordMixinController {

  final forgetEmailController = TextEditingController();
  final forgetEmailFocusNode = FocusNode();

  final isLoading = false.obs;

  final authRepo = Get.find<AuthRepository>();
  final Rxn<ResendOtpResponse> resendOtpResponse = Rxn();
  final forgetFormKey = GlobalKey<FormState>();


  Future<void> forgetPassword(String email) async {
    if (isLoading.value) return;

    try {
      if (forgetFormKey.currentState?.validate() ?? false) {
        isLoading.value = true;
        ResendOtpRequest request = ResendOtpRequest(email: email

        );

        var result =await authRepo.resendOtp(request);
        if (result is ApiSuccess<ResendOtpResponse>) {
          resendOtpResponse.value = result.data;
          AppStorage().saveUserEmail(resendOtpResponse.value?.data?.email ?? '');
          SnackBarUtil.showSuccess(result.data.message);
          Get.to(() => VerifyCodeWidget());
        } else if (result is ApiFailure<ResendOtpResponse>) {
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


  void forgetClearFields() {
    forgetEmailController.clear();

  }




}