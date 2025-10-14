import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:sworn_app/app/modules/create_pod_screen/views/create_pod_step_3_screen_view.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/common_layout.dart';
import 'package:sworn_app/presentation/widgets/custom_elevated_button.dart';
import 'package:sworn_app/presentation/widgets/custom_text_field.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

import '../controllers/create_pod_screen_controller.dart';

class CreatePodStepTwoScreenView extends GetView<CreatePodScreenController> {
  const CreatePodStepTwoScreenView({super.key});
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
                'Step 2 of 3',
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
                  Text('Challenge Settings', style: Theme.of(context).textTheme.labelLarge),
                  SizedBox(height: SizeConfig.getHeight(20)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: SizeConfig.getWidth(170),
                        child: CustomTextField(
                          label: 'Duration (days)',
                          hintText: 'Duration (days)',
                          controller: TextEditingController(),
                          filled: true,
                          fillColor: Color.fromRGBO(25, 25, 25, 0.6),
                          borderColor: AppColors.otpBorderColor,
                          focusedBorderColor: AppColors.otpBorderColor,
                        ),
                      ),

                      SizedBox(
                        width: SizeConfig.getWidth(170),
                        child: CustomTextField(
                          label: 'Buy-in Amount \$',
                          hintText: 'Buy-in Amount \$',
                          controller: TextEditingController(),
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
                          label: 'Min Participants',
                          hintText: 'Min Participants',
                          controller: TextEditingController(),
                          filled: true,
                          fillColor: Color.fromRGBO(25, 25, 25, 0.6),
                          borderColor: AppColors.otpBorderColor,
                          focusedBorderColor: AppColors.otpBorderColor,
                        ),
                      ),

                      SizedBox(
                        width: SizeConfig.getWidth(170),
                        child: CustomTextField(
                          label: 'Max Participants',
                          hintText: 'Max Participants',
                          controller: TextEditingController(),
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
                    label: 'Start Date',
                    hintText: 'Start Date',
                    controller: TextEditingController(),
                    filled: true,
                    fillColor: Color.fromRGBO(25, 25, 25, 0.6),
                    borderColor: AppColors.otpBorderColor,
                    focusedBorderColor: AppColors.otpBorderColor,
                  ),
                ],
              ),
            ),

            SizedBox(height: SizeConfig.getHeight(15)),
            Text('Payout Structure', style: Theme.of(context).textTheme.labelLarge),
            SizedBox(height: SizeConfig.getHeight(12)),
            Obx(
              () => Column(
                children: [
                  SelectableOption(
                    value: 1,
                    groupValue: controller.selectedValue.value,
                    headingText: 'Equal Split',
                    text: 'All winners receive equal share of the pot',
                    icon: AppImages.communityIcon,
                    onChanged: (val) => controller.changeValue(val),
                  ),
                  SizedBox(height: SizeConfig.getHeight(12)),
                  SelectableOption(
                    value: 2,
                    groupValue: controller.selectedValue.value,
                    headingText: 'Performance Based',
                    text: 'Payouts based on streak strength and completion quality',
                    icon: AppImages.arrowGrowthIcon,
                    onChanged: (val) => controller.changeValue(val),
                  ),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(25)),
            Container(
              padding:  EdgeInsets.symmetric(vertical: SizeConfig.getHeight(20), horizontal: SizeConfig.getWidth(20)),
              decoration: BoxDecoration(color: AppColors.yellowLight, borderRadius: BorderRadius.circular(15)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppImages.potIcon,
                        height: SizeConfig.getHeight(22),
                        width: SizeConfig.getWidth(22),
                        colorFilter: const ColorFilter.mode(AppColors.blackLight, BlendMode.srcIn),
                      ),
                      SizedBox(width: 5),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: '\$750\n',
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700, color: AppColors.blackLight),
                            ),
                            TextSpan(
                              text: 'Total Pot',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.blackLight,fontWeight: FontWeight.w300),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppImages.moneyIcon,
                        height: SizeConfig.getHeight(18),
                        width: SizeConfig.getWidth(18),
                      ),
                      SizedBox(width: 5),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: '\$66\n',
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700, color: AppColors.blackLight),
                            ),
                            TextSpan(
                              text: 'Potential Winner Payout',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.blackLight,fontWeight: FontWeight.w300),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(25)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomElevatedButton(height: 40, width: 120,text: 'Back', onPressed: (){
                  Get.back();
                },borderRadius: 8,isOutlined: true, borderColor: AppColors.primaryMid,  textStyle: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),),
                GradientButton(height: 40, width: 180,text: 'Next: Rules & Review', onPressed: () {
                  Get.to(CreatePodStepThreeScreenView());
                },borderRadius: 8,),
              ],
            ),
            SizedBox(height: SizeConfig.getHeight(25)),
          ],
        ),
      ),
    );
  }
}

class SelectableOption extends StatelessWidget {
  final int value;
  final int groupValue;
  final String text;
  final String headingText;
  final String icon;
  final ValueChanged<int> onChanged;
  final Color selectedBackgroundColor;
  final Color unselectedBackgroundColor;
  final Color selectedBorderColor;
  final Color unselectedBorderColor;
  final Color selectedRadioColor;
  final Color unselectedRadioColor;
  final Color textColor;

  const SelectableOption({
    super.key,
    required this.value,
    required this.groupValue,
    required this.text,
    required this.headingText,
    required this.icon,
    required this.onChanged,
    this.selectedBackgroundColor = Colors.white,
    this.unselectedBackgroundColor = Colors.transparent,
    this.selectedBorderColor = Colors.white,
    this.unselectedBorderColor = Colors.white,
    this.selectedRadioColor = Colors.black,
    this.unselectedRadioColor = Colors.white,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = value == groupValue;

    return GestureDetector(
      onTap: () => onChanged(value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: isSelected ? selectedBackgroundColor : unselectedBackgroundColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: isSelected ? selectedBorderColor : unselectedBorderColor, width: 1.5),
        ),
        child: Row(
          children: [
            Radio<int>(
              value: value,
              groupValue: groupValue,
              onChanged: (val) => onChanged(val!),
              activeColor: isSelected ? selectedRadioColor : unselectedRadioColor,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            const SizedBox(width: 2),
            SvgPicture.asset(icon, color: isSelected ? selectedRadioColor : unselectedRadioColor),
            const SizedBox(width: 10),
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '$headingText\n',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: isSelected ? selectedRadioColor : textColor,
                      ),
                    ),
                    TextSpan(
                      text: text,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w300,
                        color: isSelected ? selectedRadioColor : textColor,
                      ),
                    ),
                  ],
                ),
                softWrap: true,
                overflow: TextOverflow.visible,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
