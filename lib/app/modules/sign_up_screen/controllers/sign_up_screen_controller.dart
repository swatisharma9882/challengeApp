import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/datasources/shared_preferences.dart';
import 'package:sworn_app/data/model/request_model/sign_up_request.dart';
import 'package:sworn_app/data/model/response_model/sign_up_response.dart';
import 'package:sworn_app/domain/entities/mixins/validation_mixin.dart';
import 'package:sworn_app/domain/repositories/auth_repository.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';



class SignUpScreenController extends GetxController with ValidationMixin {
  final authRepo = Get.find<AuthRepository>();
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final fullNameFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  final confirmPasswordFocusNode = FocusNode();

  final signUpFormKey = GlobalKey<FormState>();
  final RxBool isLoading = false.obs;
  final Rxn<SignupResponse> signUpResponse = Rxn();

  Future<void> submitSignup(String type,  {User? googleUser}) async {
    if (isLoading.value) return;

    try {
      if (type != 'GOOGLE' && !(signUpFormKey.currentState?.validate() ?? false)) {
        return;
      }

      isLoading.value = true;

      SignupRequest request;

      if (type == 'GOOGLE' && googleUser != null) {
        request = SignupRequest(
          name: googleUser.displayName ?? '',
          email: googleUser.email??'',
          type: type,
          password: '',
        );
      } else {
        request = SignupRequest(
          name: fullNameController.text,
          email: emailController.text,
          type: type,
          password: passwordController.text,
        );
      }

      var result = await authRepo.signup(request);

      if (result is ApiSuccess<SignupResponse>) {
        signUpResponse.value = result.data;

        SnackBarUtil.showSuccess(result.data.message);

        if (type == 'GOOGLE') {
          bool questionsDone = AppStorage().getIsQuestionCompleted()??false;
          if(questionsDone){

            Get.offAllNamed(Routes.BOTTOM_NAV_BAR_SCREEN);
          }else{
            Get.offAllNamed(Routes.QUESTIONS_SCREEN);
          }

        } else {
          Get.toNamed(Routes.VERIFY_OTP_SCREEN);
        }
      } else if (result is ApiFailure<SignupResponse>) {
        SnackBarUtil.showError(result.error.message);
      }
    } catch (e) {
      await Future.delayed(Duration.zero);
      SnackBarUtil.showError('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }


  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    fullNameFocusNode.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();

    super.onClose();
  }


}
