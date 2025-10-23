import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/create_pod_screen/controllers/create_pod_screen_controller.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/custom_text_field.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class ChallengeSettingContainerWidget extends GetView<CreatePodScreenController> {
  const ChallengeSettingContainerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(10), vertical: SizeConfig.getHeight(20)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(image: AssetImage(AppImages.bottomContainer), fit: BoxFit.cover),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(S.of(context).challengeSettings, style: Theme.of(context).textTheme.labelLarge),
          SizedBox(height: SizeConfig.getHeight(20)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: SizeConfig.getWidth(170),
                child: CustomTextField(
                  keyboardType: TextInputType.number,
                  label: S.of(context).durationDays,
                  hintText: S.of(context).durationDays,
                  controller: controller.durationController,
                  focusNode: controller.durationFocusNode,
                  nextFocusNode: controller.buyAmountFocusNode,
                  validator: controller.validateChallengeDuration,
                  filled: true,
                  fillColor: Color.fromRGBO(25, 25, 25, 0.6),
                  borderColor: AppColors.otpBorderColor,
                  focusedBorderColor: AppColors.otpBorderColor,
                ),
              ),

              SizedBox(
                width: SizeConfig.getWidth(170),
                child: CustomTextField(
                  keyboardType: TextInputType.number,
                  label: S.of(context).buyInAmount,
                  hintText: S.of(context).buyinAmount,
                  controller: controller.buyAmountController,
                  focusNode: controller.buyAmountFocusNode,
                  nextFocusNode: controller.minParticipantsFocusNode,
                  validator: controller.validateChallengeBuyAmount,
                  filled: true,
                  fillColor: Color.fromRGBO(25, 25, 25, 0.6),
                  borderColor: AppColors.otpBorderColor,
                  focusedBorderColor: AppColors.otpBorderColor,
                ),
              ),
            ],
          ),

          SizedBox(height: SizeConfig.getHeight(15)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: SizeConfig.getWidth(170),
                child: CustomTextField(
                  keyboardType: TextInputType.number,
                  label: S.of(context).minParticipants,
                  hintText: S.of(context).minParticipants,
                  controller: controller.minParticipantsController,
                  focusNode: controller.minParticipantsFocusNode,
                  nextFocusNode: controller.maxParticipantsFocusNode,
                  validator: controller.validateMinParticipants,
                  filled: true,
                  fillColor: Color.fromRGBO(25, 25, 25, 0.6),
                  borderColor: AppColors.otpBorderColor,
                  focusedBorderColor: AppColors.otpBorderColor,
                ),
              ),

              SizedBox(
                width: SizeConfig.getWidth(170),
                child: CustomTextField(
                  keyboardType: TextInputType.number,
                  label: S.of(context).maxParticipants,
                  hintText: S.of(context).maxParticipants,
                  controller: controller.maxParticipantsController,
                  focusNode: controller.maxParticipantsFocusNode,
                  filled: true,
                  fillColor: Color.fromRGBO(25, 25, 25, 0.6),
                  borderColor: AppColors.otpBorderColor,
                  focusedBorderColor: AppColors.otpBorderColor,
                ),
              ),
            ],
          ),

          SizedBox(height: SizeConfig.getHeight(15)),
          CustomTextField(
            label: S.of(context).startDate,
            hintText: S.of(context).startDate,
            controller: controller.startDateController,
            validator: controller.validateChallengeStartDate,
            filled: true,
            fillColor: const Color.fromRGBO(25, 25, 25, 0.6),
            borderColor: AppColors.otpBorderColor,
            focusedBorderColor: AppColors.otpBorderColor,
            readOnly: true,
            onTap: () {
              controller.selectDate(context);
            },
          ),
        ],
      ),
    );
  }
}
