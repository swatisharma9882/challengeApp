import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/sign_in_screen/controllers/sign_in_screen_controller.dart';
import 'package:sworn_app/app/modules/sign_in_screen/views/widgets/verify_code_widget.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';

import 'package:sworn_app/presentation/widgets/custom_auth_header.dart';
import 'package:sworn_app/presentation/widgets/custom_text_field.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';


class ForgetPasswordWidget extends GetView<SignInScreenController> {
  const ForgetPasswordWidget({super.key});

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
              key: controller.forgetFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTopHeader(
                    iconPath: AppImages.backArrow,
                    borderColor: AppColors.black,
                    onBackTap: () {
                      controller.clearTextFormFields();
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
                    'Forget Password',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: SizeConfig.getTextSize(26),
                    ),
                  ),
                  SizedBox(height: SizeConfig.getHeight(20)),
                  Text(
                    'Please enter your email below to receive password reset instructions',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: SizeConfig.getTextSize(14),
                      color: AppColors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  SizedBox(height: SizeConfig.getHeight(30)),
                  CustomTextField(
                    hintText: 'Email Id*',
                    label: 'Email Id*',
                    controller: controller.forgetEmailController,
                    focusNode: controller.forgetEmailFocusNode,
                    onSubmitted: (val) {
                      controller.forgetPassword(controller.forgetEmailController.text);
                    },
                    validator: controller.validateEmail,
                  ),

                  SizedBox(height: SizeConfig.getHeight(50)),
                  GradientButton(
                    onPressed: () {
                      controller.forgetPassword(controller.forgetEmailController.text);
                    },
                    text: 'Next',
                    height: SizeConfig.getHeight(48),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
