import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:sworn_app/app/services/google_signin_service.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/common_loader.dart';
import 'package:sworn_app/presentation/widgets/custom_text_field.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/presentation/widgets/custom_divider_line.dart';
import 'package:sworn_app/presentation/widgets/custom_rich_text.dart';
import 'package:sworn_app/presentation/widgets/custom_auth_header.dart';

import '../controllers/sign_up_screen_controller.dart';

class SignUpScreenView extends GetView<SignUpScreenController> {
  const SignUpScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          SizedBox(
            height: SizeConfig.getHeight(956),
            width: double.infinity,
            child: Image.asset(AppImages.backgroundImage, fit: BoxFit.cover, filterQuality: FilterQuality.high),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20), vertical: SizeConfig.getHeight(40)),
            child: Form(
              key: controller.signUpFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTopHeader(
                    title: S.of(context).signUp,
                    iconPath: AppImages.backArrow,
                    borderColor: AppColors.black,
                    onBackTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  SizedBox(height: SizeConfig.getHeight(170)),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            S.of(context).createYourAccount,
                            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: SizeConfig.getTextSize(26),
                            ),
                          ),
                          SizedBox(height: SizeConfig.getHeight(14)),
                          CustomTextField(
                            hintText: S.of(context).fullName,
                            label: S.of(context).fullName,
                            controller: controller.fullNameController,
                            focusNode: controller.fullNameFocusNode,
                            nextFocusNode: controller.emailFocusNode,
                            validator: controller.validateFullName,
                          ),
                          SizedBox(height: SizeConfig.getHeight(14)),
                          CustomTextField(
                            hintText: S.of(context).emailId,
                            label: S.of(context).emailId,
                            controller: controller.emailController,
                            focusNode: controller.emailFocusNode,
                            nextFocusNode: controller.passwordFocusNode,
                            validator: controller.validateEmail,
                          ),
                          SizedBox(height: SizeConfig.getHeight(14)),
                          CustomTextField(
                            hintText: S.of(context).createPassword,
                            label: S.of(context).createPassword,
                            isPassword: true,
                            controller: controller.passwordController,
                            focusNode: controller.passwordFocusNode,
                            nextFocusNode: controller.confirmPasswordFocusNode,
                            validator: controller.validatePassword,
                          ),
                          SizedBox(height: SizeConfig.getHeight(12)),
                          CustomTextField(
                            hintText: S.of(context).confirmPassword,
                            label: S.of(context).confirmPassword,
                            isPassword: true,
                            controller: controller.confirmPasswordController,
                            focusNode: controller.confirmPasswordFocusNode,
                            onSubmitted: (val) => controller.submitSignup('MANUAL'),
                            validator: (value) =>
                                controller.validateConfirmPassword(value, controller.passwordController.text),
                          ),

                          SizedBox(height: SizeConfig.getHeight(20)),
                          OrDivider(dividerColor: AppColors.dividerColor, text: S.of(context).or),
                          SizedBox(height: SizeConfig.getHeight(20)),
                          GestureDetector(
                            onTap: ()async{
                              final user = await GoogleSignInService.signInWithGoogle();
                              if (user != null) {
                                print('Signed in: ${user.displayName} | ${user.email}');
                                controller.submitSignup('GOOGLE');
                              } else {
                                print('Sign in canceled');

                              }
                              controller.submitSignup('GOOGLE');
                            },
                            child: Align(
                              alignment: Alignment.center,
                              child: Container(
                                height: SizeConfig.getHeight(40),
                                width: SizeConfig.getWidth(40),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: AppColors.white),
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    AppImages.google,
                                    height: SizeConfig.getHeight(24),
                                    width: SizeConfig.getWidth(24),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: SizeConfig.getHeight(20)),
                          GradientButton(
                            onPressed: () {
                              controller.submitSignup('MANUAL');
                            },

                            height: SizeConfig.getHeight(48),
                            text: S.of(context).continueButton,
                          ),
                          SizedBox(height: SizeConfig.getHeight(25)),
                          Align(
                            alignment: Alignment.center,
                            child: CustomRichText(
                              normalText: S.of(context).alreadyHaveAnAccount,
                              actionText: S.of(context).signIn,
                              onTap: () {
                                Get.toNamed('/sign-in-screen');
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Obx(() => controller.isLoading.value
              ? Container(
            color: Colors.black38,
            child: Center(child: CustomLoader()),
          )
              : SizedBox.shrink()),
        ],
      ),
    );
  }
}
