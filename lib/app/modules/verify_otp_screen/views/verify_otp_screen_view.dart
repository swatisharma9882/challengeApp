import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';

import 'package:get/get.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/data/datasources/shared_preferences.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/common_loader.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/presentation/widgets/custom_rich_text.dart';
import 'package:sworn_app/presentation/widgets/custom_auth_header.dart';

import '../controllers/verify_otp_screen_controller.dart';

class VerifyOtpScreenView extends GetView<VerifyOtpScreenController> {
  const VerifyOtpScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    final email = AppStorage().getUserEmail();
    print(email);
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
                          S.of(context).verifyYourAccount,
                          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: SizeConfig.getTextSize(26),
                          ),
                        ),
                        SizedBox(height: SizeConfig.getHeight(22)),
                        CustomRichText(
                          normalText: S.of(context).enterTheOtpYouReceivedOnYourEmailId,
                          actionText: " $email",
                          onTap: () {
                            debugPrint(S.of(context).resendCode);
                          },
                          textAlign: TextAlign.left,
                        ),
                        SizedBox(height: SizeConfig.getHeight(35)),

                        Obx(
                          () => OtpTextField(
                            clearText: controller.isClear.value,
                            showCursor: false,
                            numberOfFields: controller.otpLength.value,
                            borderColor: AppColors.otpBorderColor,
                            enabledBorderColor: AppColors.otpBorderColor,
                            focusedBorderColor: AppColors.white,
                            borderWidth: 1,
                            showFieldAsBox: true,
                            fieldWidth: SizeConfig.getWidth(52),
                            fieldHeight: SizeConfig.getHeight(61),
                            borderRadius: BorderRadius.circular(10),
                            fillColor: AppColors.otpFilledColor,
                            filled: true,
                            textStyle: Theme.of(
                              context,
                            ).textTheme.headlineSmall?.copyWith(color: AppColors.white, fontWeight: FontWeight.w400),
                            onCodeChanged: (code) => controller.onOtpChanged(code),
                            onSubmit: (verificationCode) => controller.onOtpChanged(verificationCode),
                            margin: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(5)),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: SizeConfig.getWidth(12),
                              vertical: SizeConfig.getHeight(18),
                            ),
                          ),
                        ),

                        SizedBox(height: SizeConfig.getHeight(40)),
                        Align(
                          alignment: Alignment.center,
                          child: Obx(
                            () => CustomRichText(
                              normalText: S.of(context).didntReceiveACode,
                              actionText: controller.timerSeconds.value == 0
                                  ? S.of(context).resendCode
                                  : 'Resend Code in ${controller.timerSeconds.value} secs',
                              onTap: () {
                                if (controller.timerSeconds.value == 0) {
                                  controller.resendOtp(email ?? "","");
                                  debugPrint('Resend Code tapped');
                                }
                              },
                              actionStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontSize: SizeConfig.getTextSize(12),
                                fontWeight: controller.timerSeconds.value == 0 ? FontWeight.w600 : FontWeight.w300,
                                color: AppColors.primaryMid,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: SizeConfig.getHeight(55)),
                        GradientButton(
                          onPressed: () {
                            controller.submitOtp(email ?? "");

                          },
                          text: S.of(context).letsGetStarted,
                          height: SizeConfig.getHeight(48),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () => controller.isLoading.value
                ? Container(
                    color: Colors.black38,
                    child: Center(child: CustomLoader()),
                  )
                : SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
