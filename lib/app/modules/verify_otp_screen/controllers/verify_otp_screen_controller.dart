import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/datasources/shared_preferences.dart';
import 'package:sworn_app/data/model/request_model/resend_otp_request.dart';
import 'package:sworn_app/data/model/request_model/verify_otp_request.dart';
import 'package:sworn_app/data/model/response_model/resend_otp_response.dart';
import 'package:sworn_app/data/model/response_model/verify_otp_response.dart';
import 'package:sworn_app/domain/repositories/auth_repository.dart';
import 'package:sworn_app/presentation/widgets/common_loader.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';

class VerifyOtpScreenController extends GetxController {
  final authRepo = Get.find<AuthRepository>();
  final otpController = TextEditingController();
  final otpFocusNode = FocusNode();
  final otpLength = 4.obs;
  final RxBool isLoading = false.obs;
  RxBool isClear = false.obs;
  final Rxn<VerifyOtpResponse> signUpResponse = Rxn();
  final Rxn<ResendOtpResponse> resendOtpResponse = Rxn();

  final timerSeconds = 60.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  @override
  void onClose() {
    otpController.dispose();
    otpFocusNode.dispose();
    _timer?.cancel();
    super.onClose();
  }

  void onOtpChanged(String otp) {
    otpController.value = otpController.value.copyWith(
      text: otp,
      selection: TextSelection.collapsed(offset: otp.length),
      composing: TextRange.empty,
    );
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

        var result =await authRepo.verifyOtp(request);
        if (result is ApiSuccess<VerifyOtpResponse>) {
          signUpResponse.value = result.data;
          SnackBarUtil.showSuccess(result.data.message);
          Get.toNamed(Routes.QUESTIONS_SCREEN);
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

  void startTimer() {
    _timer?.cancel();
    timerSeconds.value = 60;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timerSeconds.value > 0) {
        timerSeconds.value--;
      } else {
        timer.cancel();
      }
    });
  }
}
