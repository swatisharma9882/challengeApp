import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/common_layout.dart';
import 'package:sworn_app/presentation/widgets/custom_elevated_button.dart';
import 'package:sworn_app/presentation/widgets/custom_text_field.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

import '../controllers/create_pod_screen_controller.dart';

class CreatePodStepThreeScreenView extends GetView<CreatePodScreenController> {
  const CreatePodStepThreeScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return CommonLayout(
      headerTitle: 'Create Challenge Pot',
      boldWords: ['Create'],
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(30)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(50)),
              child: Text(
                'Step 3 of 3',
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
                  Text('Challenge Rules', style: Theme.of(context).textTheme.labelLarge),

                  SizedBox(height: SizeConfig.getHeight(15)),
                  CustomTextField(
                    label: 'Daily Requirements',
                    hintText: 'Daily Requirements',
                    controller: TextEditingController(),
                    filled: true,
                    fillColor: Color.fromRGBO(25, 25, 25, 0.6),
                    borderColor: AppColors.otpBorderColor,
                    focusedBorderColor: AppColors.otpBorderColor,
                  ),
                  SizedBox(height: SizeConfig.getHeight(15)),
                  Container(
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
                        SizedBox(height: SizeConfig.getWidth(5)),
                        Text('Add Rule', style: Theme.of(context).textTheme.labelLarge),
                      ],
                    ),
                  ),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Title:', style: Theme.of(context).textTheme.bodySmall),
                Text('Early Morning Workout', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            SizedBox(height: SizeConfig.getHeight(5)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Duration:', style: Theme.of(context).textTheme.bodySmall),
                Text(' 30 days', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            SizedBox(height: SizeConfig.getHeight(5)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Buy-in:', style: Theme.of(context).textTheme.bodySmall),
                Text('\$20', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            SizedBox(height: SizeConfig.getHeight(5)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Participants:', style: Theme.of(context).textTheme.bodySmall),
                Text('10-50', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            SizedBox(height: SizeConfig.getHeight(5)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Payout:', style: Theme.of(context).textTheme.bodySmall),
                Text('Equal split', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            SizedBox(height: SizeConfig.getHeight(5)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Start Date:', style: Theme.of(context).textTheme.bodySmall),
                Text('2025-12-11', style: Theme.of(context).textTheme.bodySmall),
              ],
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
                              color: AppColors.termsColor
                            ),
                          ),
                          TextSpan(
                            text:
                                "As the creator, you'll automatically join the challenge and pay the buy-in amount. Challenge will only start if minimum participants is reached by the start date.",
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: SizeConfig.getTextSize(10),
                              fontWeight: FontWeight.w300,
                                color: AppColors.termsColor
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
                GradientButton(height: 40, width: 180, text: 'Next: Rules & Review', onPressed: () {}, borderRadius: 8),
              ],
            ),
            SizedBox(height: SizeConfig.getHeight(25)),
          ],
        ),
      ),
    );
  }
}
