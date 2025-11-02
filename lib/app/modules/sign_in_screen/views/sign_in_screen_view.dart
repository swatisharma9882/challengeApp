import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/sign_in_screen/views/widgets/forget_password_widget.dart';
import 'package:sworn_app/app/modules/sign_up_screen/controllers/sign_up_screen_controller.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/app/services/google_signin_service.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/custom_text_field.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/presentation/widgets/custom_divider_line.dart';
import 'package:sworn_app/presentation/widgets/custom_rich_text.dart';
import 'package:sworn_app/presentation/widgets/custom_auth_header.dart';

import '../controllers/sign_in_screen_controller.dart';

class SignInScreenView extends GetView<SignInScreenController> {
  const SignInScreenView({super.key});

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
              key: controller.logInFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTopHeader(
                    title: S.of(context).signIn,
                    iconPath: AppImages.backArrow,
                    borderColor: AppColors.black,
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
                    S.of(context).welcomeBack,
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: SizeConfig.getTextSize(26),
                    ),
                  ),
                  Text(
                    'Alex Russo',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: SizeConfig.getTextSize(16),
                      color: AppColors.white,
                      fontWeight: FontWeight.w300,
                    ),
                  ),

                  SizedBox(height: SizeConfig.getHeight(35)),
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
                    hintText: S.of(context).password,
                    label: S.of(context).password,
                    isPassword: true,
                    controller: controller.passwordController,
                    focusNode: controller.passwordFocusNode,
                    onSubmitted: (val) {
                      Get.offAllNamed(Routes.BOTTOM_NAV_BAR_SCREEN);
                      // controller.submitSignIn();
                    },
                    validator: controller.validatePassword,
                  ),
                  SizedBox(height: SizeConfig.getHeight(5)),
                  GestureDetector(
                    onTap: () {
                      controller.clearTextFormFields();
                      Get.to(() => ForgetPasswordWidget());
                    },
                    child: Text(
                      S.of(context).forgotPassword,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Color(0xff166DF8),
                        fontWeight: FontWeight.w600,
                        fontSize: SizeConfig.getHeight(13),
                      ),
                    ),
                  ),
                  SizedBox(height: SizeConfig.getHeight(20)),
                  OrDivider(dividerColor: AppColors.dividerColor, text: S.of(context).or),
                  SizedBox(height: SizeConfig.getHeight(20)),
                  GestureDetector(
                    onTap: ()async{
                      final user = await GoogleSignInService.signInWithGoogle();
                      if (user != null) {
                        final SignUpScreenController controller = Get.put(SignUpScreenController());
                        controller.submitSignup('GOOGLE', googleUser: user);
                      } else {
                        AppLogger.instance.e('Sign in canceled');

                      }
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
                  SizedBox(height: SizeConfig.getHeight(30)),
                  GradientButton(
                    onPressed:() {Get.offAllNamed(Routes.BOTTOM_NAV_BAR_SCREEN);},
                    // onPressed: controller.submitSignIn,
                    text: S.of(context).signIn,
                    height: SizeConfig.getHeight(48),
                  ),
                  SizedBox(height: SizeConfig.getHeight(80)),
                  Align(
                    alignment: Alignment.center,
                    child: CustomRichText(
                      normalText: S.of(context).dontHaveAnAccount,
                      actionText: S.of(context).signUp,
                      onTap: () {
                        Get.toNamed('/sign-up-screen');
                      },
                    ),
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
