import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/sign_in_screen/views/widgets/new_password_widget.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/model/request_model/resend_otp_request.dart';
import 'package:sworn_app/data/model/request_model/verify_otp_request.dart';
import 'package:sworn_app/data/model/response_model/resend_otp_response.dart';
import 'package:sworn_app/data/model/response_model/verify_otp_response.dart';
import 'package:sworn_app/domain/repositories/auth_repository.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';

mixin VerifyCodeMixinController {

  final otpController = TextEditingController();
  final otpFocusNode = FocusNode();
  final otpLength = 4.obs;
  final isLoading = false.obs;

  final timerSeconds = 60.obs;
  Timer? timer;

  RxBool isClear = false.obs;
  final Rxn<VerifyOtpResponse> signUpResponse = Rxn();
  final Rxn<ResendOtpResponse> resendOtpResponse = Rxn();
  final authRepo = Get.find<AuthRepository>();

  void onOtpChanged(String otp) {
    otpController.value = otpController.value.copyWith(
      text: otp,
      selection: TextSelection.collapsed(offset: otp.length),
      composing: TextRange.empty,
    );
  }

  void verifyOtp() {
    otpFocusNode.unfocus();
    isLoading.value = true;

    Timer(const Duration(seconds: 2), () {
      isLoading.value = false;
      print('OTP Verified: ${otpController.text}');
      // Navigate to next screen if needed
      // Get.toNamed('/next-screen');
    });
  }

  void retry() {
    otpController.clear();
    startTimer();
    print("OTP resent!");
  }

  void startTimer() {
    timer?.cancel();
    timerSeconds.value = 60;

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timerSeconds.value > 0) {
        timerSeconds.value--;
      } else {
        timer.cancel();
      }
    });
  }


  Future<void> submitOtp(String email) async {
    if (isLoading.value) return;
    if (otpController.text.trim().isEmpty) {
      SnackBarUtil.showError('OTP is required');
      return;
      // 567241
    }

    try {
      isLoading.value = true;
      VerifyOtpRequest request = VerifyOtpRequest(email: email, otp: int.parse(otpController.text)

      );

      var result =await authRepo.forgetVerifyOtp(request);
      if (result is ApiSuccess<VerifyOtpResponse>) {
        signUpResponse.value = result.data;
        SnackBarUtil.showSuccess(result.data.message);
        Get.to(() => NewPasswordWidget());
      } else if (result is ApiFailure<VerifyOtpResponse>) {
        SnackBarUtil.showError(result.error.message);
      }
    } catch (e) {
      await Future.delayed(Duration.zero);
      SnackBarUtil.showError(' Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void clearOtp() {
    isClear.value = true;
    Future.delayed(Duration(milliseconds: 100), () {
      isClear.value = false;
    });
  }

  Future<void> resendOtp(String email,String otp) async {
    clearOtp();
    startTimer();
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      ResendOtpRequest request = ResendOtpRequest(email: email);

      var result =await authRepo.resendOtp(request);
      if (result is ApiSuccess<ResendOtpResponse>) {
        resendOtpResponse.value = result.data;
        SnackBarUtil.showSuccess(result.data.message);
      } else if (result is ApiFailure<ResendOtpResponse>) {
        SnackBarUtil.showError(result.error.message);
      }
    } catch (e) {
      await Future.delayed(Duration.zero);
      SnackBarUtil.showError(' Error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}