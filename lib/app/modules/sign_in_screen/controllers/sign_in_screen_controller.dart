import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/datasources/shared_preferences.dart';
import 'package:sworn_app/data/model/request_model/sign_in_request.dart';
import 'package:sworn_app/data/model/response_model/sign_in_response.dart';
import 'package:sworn_app/domain/entities/mixins/forget_password_mixin.dart';
import 'package:sworn_app/domain/entities/mixins/reset_password_mixin.dart';
import 'package:sworn_app/domain/entities/mixins/validation_mixin.dart';
import 'package:sworn_app/domain/entities/mixins/verify_code_mixin.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';


class SignInScreenController extends GetxController with ValidationMixin,ForgetPasswordMixinController,VerifyCodeMixinController,ResetPasswordMixinController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  final logInFormKey = GlobalKey<FormState>();
  final Rxn<SignInResponse> signInResponse = Rxn();


  Future<void> submitSignIn() async {
    if (isLoading.value) return;

    try {
      if (logInFormKey.currentState?.validate() ?? false) {
        isLoading.value = true;
        SignInRequest request = SignInRequest(email: emailController.text, password: passwordController.text);

        var result =await authRepo.signIn(request);
        if (result is ApiSuccess<SignInResponse>) {
          signInResponse.value = result.data;

          SnackBarUtil.showSuccess(result.data.message);
          bool questionsDone = AppStorage().getIsQuestionCompleted()??false;

          if(questionsDone){

            Get.offAllNamed(Routes.BOTTOM_NAV_BAR_SCREEN);
          }else{
            Get.offAllNamed(Routes.QUESTIONS_SCREEN);
          }

        } else if (result is ApiFailure<SignInResponse>) {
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

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    otpController.dispose();
    otpFocusNode.dispose();
    timer?.cancel();
    super.onClose();
  }

  void signIn() {
    if (logInFormKey.currentState?.validate() ?? false) {
      final email = emailController.text.trim();
      final password = passwordController.text.trim();


      Get.toNamed(Routes.BOTTOM_NAV_BAR_SCREEN);
      // debugPrint('Signing in with $email / $password');
    }
  }
  void clearTextFormFields(){
    forgetClearFields();

  }
}

