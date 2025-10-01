import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/sign_in_screen/controllers/sign_in_screen_controller.dart';
import 'package:sworn_app/app/modules/sign_in_screen/views/widgets/forget_password_widget.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/custom_auth_header.dart';
import 'package:sworn_app/presentation/widgets/custom_text_field.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class NewPasswordWidget extends GetView<SignInScreenController> {
  const NewPasswordWidget({super.key});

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
              key: controller.resetPasswordFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTopHeader(
                    borderColor: AppColors.black,
                    iconPath: AppImages.backArrow,
                    onBackTap: () {
                      Get.back();
                    },
                    titleStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.blackLight,
                      fontWeight: FontWeight.w600,
                      fontSize: SizeConfig.getTextSize(18),
                    ),
                  ),

                  SizedBox(height: SizeConfig.getHeight(170)),
                  Text(
                    'Please Enter New Password',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: SizeConfig.getTextSize(26),
                    ),
                  ),

                  SizedBox(height: SizeConfig.getHeight(30)),
                  CustomTextField(
                    hintText: 'Create Password',
                    label: 'Create Password',
                    controller: controller.newPasswordController,
                    focusNode: controller.newPasswordFocusNode,
                    nextFocusNode: controller.confirmPasswordFocusNode,
                    validator: controller.validatePassword,
                  ),
                  SizedBox(height: SizeConfig.getHeight(14)),
                  CustomTextField(
                    hintText: 'Confirm Password',
                    label: 'Confirm Password',
                    controller: controller.confirmPasswordController,
                    focusNode: controller.confirmPasswordFocusNode,
                    onSubmitted: (val) => controller.resetPassword(),
                    validator: (value) =>
                        controller.validateConfirmPassword(value, controller.newPasswordController.text),

                  ),
                  SizedBox(height: SizeConfig.getHeight(50)),
                  GradientButton(onPressed: () {
                    controller.resetPassword();
                  }, text: 'Change Password', height: SizeConfig.getHeight(48)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
