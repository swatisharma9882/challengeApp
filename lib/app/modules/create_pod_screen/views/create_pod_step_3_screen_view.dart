import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/core/utils/helpers.dart';
import 'package:sworn_app/data/model/request_model/create_pot_request.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/common_layout.dart';
import 'package:sworn_app/presentation/widgets/common_loader.dart';
import 'package:sworn_app/presentation/widgets/custom_elevated_button.dart';
import 'package:sworn_app/presentation/widgets/custom_text_field.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

import '../controllers/create_pod_screen_controller.dart';

class CreatePodStepThreeScreenView extends GetView<CreatePodScreenController> {
  const CreatePodStepThreeScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    final args = Get.arguments;
    final reviewFields = [
      {'label': 'Title:', 'value': controller.challengeTitleController.text.trim()},
      {'label': 'Duration:', 'value': controller.durationController.text.trim()},
      {'label': 'Buy-in:', 'value': controller.buyAmountController.text.trim()},
      {'label': 'Participants:', 'value': "${controller.minParticipantsController.text.trim()}-${controller.maxParticipantsController.text.trim()}"},
      {'label': 'Payout:', 'value': controller.selectedPayoutStructure.value=='equal'?'Equal split':'Performance based'},
      {'label': 'Start Date:', 'value': controller.startDateController.text.trim()},
    ];
    return Stack(
      children: [
        CommonLayout(
        headerTitle: S.of(context).createChallengePot,
        boldWords: [S.of(context).create],
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(30)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(50)),
                child: Text(
                  S.of(context).step3Of3,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(color: AppColors.white, fontWeight: FontWeight.w300),
                ),
              ),
              SizedBox(height: SizeConfig.getHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(10), vertical: SizeConfig.getHeight(20)),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(image: AssetImage(AppImages.bottomContainer), fit: BoxFit.cover),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(S.of(context).challengeRules, style: Theme.of(context).textTheme.labelLarge),

                    SizedBox(height: SizeConfig.getHeight(15)),
                    Obx(() {
                      return Column(
                        children: [
                          for (int i = 0; i < controller.rulesControllers.length; i++) ...[
                            CustomTextField(
                              hintText: 'Enter rule ${i + 1}',
                              controller: controller.rulesControllers[i],
                              filled: true,
                              fillColor: const Color.fromRGBO(25, 25, 25, 0.6),
                              borderColor: AppColors.otpBorderColor,
                              focusedBorderColor: AppColors.otpBorderColor,
                              suffixIcon: i > 0
                                  ? IconButton(
                                      icon: const Icon(Icons.remove_circle, color: Colors.redAccent),
                                      onPressed: () => controller.removeRule(i),
                                    )
                                  : null,
                            ),
                            SizedBox(height: SizeConfig.getHeight(15)),
                          ],

                          GestureDetector(
                            onTap: controller.addRule,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: SizeConfig.getWidth(10),
                                vertical: SizeConfig.getHeight(10),
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.primaryMid),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    AppImages.addIcon,
                                    colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
                                  ),
                                  SizedBox(width: SizeConfig.getWidth(5)),
                                  Text(
                                    S.of(context).addRule,
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                    SizedBox(height: SizeConfig.getHeight(15)),
                    Obx(() {
                      return Column(
                        children: [
                          if (controller.selectedMedia.value != null) ...[
                            Container(
                              height: 100,
                              margin: EdgeInsets.only(bottom: SizeConfig.getHeight(10)),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                image: DecorationImage(
                                  image: FileImage(controller.selectedMedia.value!),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ],
                          GestureDetector(
                            onTap: controller.pickPhoto,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: SizeConfig.getWidth(10),
                                vertical: SizeConfig.getHeight(10),
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.primaryMid),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if (controller.selectedMedia.value == null)
                                    SvgPicture.asset(
                                      AppImages.addIcon,
                                      colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
                                    ),
                                  SizedBox(width: SizeConfig.getWidth(5)),
                                  Text(
                                    controller.selectedMedia.value == null ? 'Add Image' : 'Change Image',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                    SizedBox(height: SizeConfig.getHeight(5)),
                    Obx(() {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Checkbox(
                            value: controller.isChecked.value,
                            onChanged: (bool? value) {
                              controller.isChecked.value = value ?? false;
                            },
                            activeColor: AppColors.white,
                            checkColor: AppColors.black,
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.compact,
                          ),
                          Expanded(
                            child: Text(
                              'Make this a private challenge (invite-only)',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 10,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),

              SizedBox(height: SizeConfig.getHeight(15)),
              Text('Review your Challenge', style: Theme.of(context).textTheme.labelLarge),
              SizedBox(height: SizeConfig.getHeight(5)),

              ...reviewFields.map(
                (field) => Padding(
                  padding: EdgeInsets.only(bottom: SizeConfig.getHeight(5)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(field['label']!, style: Theme.of(context).textTheme.bodySmall),
                      Text(field['value']!, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
              ),
              SizedBox(height: SizeConfig.getHeight(15)),

              Container(
                padding: EdgeInsets.only(left: 20, top: 10, bottom: 10, right: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AppColors.greyBoarder),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset(AppImages.infoIcon),
                    SizedBox(width: SizeConfig.getWidth(10)),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Creator Terms:\n',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                fontSize: SizeConfig.getTextSize(10),
                                fontWeight: FontWeight.w600,
                                color: AppColors.termsColor,
                              ),
                            ),
                            TextSpan(
                              text:
                                  "As the creator, you'll automatically join the challenge and pay the buy-in amount. Challenge will only start if minimum participants is reached by the start date.",
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                fontSize: SizeConfig.getTextSize(10),
                                fontWeight: FontWeight.w300,
                                color: AppColors.termsColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: SizeConfig.getHeight(15)),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomElevatedButton(
                    height: 40,
                    width: 120,
                    text: 'Back',
                    onPressed: () {
                      Get.back();
                    },
                    borderRadius: 8,
                    isOutlined: true,
                    borderColor: AppColors.primaryMid,
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  GradientButton(
                    height: 40,
                    width: 180,
                    text: 'Next: Rules & Review',
                    onPressed: () {

                      final parsedDate = Helpers().convertToIsoUtc(controller.startDateController.text);
                      print('parsedDate $parsedDate');
                      final rules =controller.rulesControllers
                          .map((c) => c.text.trim())
                          .where((text) => text.isNotEmpty)
                          .toList();
                      final request = CreatePotRequest(
                        title: controller.challengeTitleController.text.trim(),
                        description: controller.descriptionController.text.trim(),
                        challengeCategory: controller.selectedCategoryId.value ?? '',
                        duration: int.parse(controller.durationController.text.trim()), // corrected
                        amount: int.parse(controller.buyAmountController.text.trim()),
                        minParticipants: int.parse(controller.minParticipantsController.text.trim()),
                        maxParticipants: int.parse(controller.maxParticipantsController.text.trim()),
                        payout: controller.selectedPayoutStructure.value,
                        image: controller.selectedMedia.value?.path,
                        rules: rules,
                        isPaid: true,
                        makeChallenge: controller.isChecked.value == false ? "public" : "private",
                     startDate:parsedDate
                      );

// Pass request to the function
                      controller.createPot(request);

                    },
                    borderRadius: 8,
                  ),
                ],
              ),
              SizedBox(height: SizeConfig.getHeight(25)),
            ],
          ),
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
    );
  }
}
