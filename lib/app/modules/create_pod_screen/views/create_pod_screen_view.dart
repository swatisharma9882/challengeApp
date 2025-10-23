import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/common_loader.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/presentation/widgets/common_layout.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/custom_text_field.dart';
import 'package:sworn_app/app/modules/create_pod_screen/views/create_pod_step_2_screen.dart';
import '../controllers/create_pod_screen_controller.dart';

class CreatePodStepOneScreenView extends GetView<CreatePodScreenController> {
  const CreatePodStepOneScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CommonLayout(
          headerTitle: S.of(context).createChallengePot,
          boldWords: [S.of(context).create],
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(30)),
            child: Form(
              key: controller.stepOneFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(50)),
                    child: Text(
                      S.of(context).step1Of3,
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall?.copyWith(color: AppColors.white, fontWeight: FontWeight.w300),
                    ),
                  ),
                  SizedBox(height: SizeConfig.getHeight(20)),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.getWidth(10),
                      vertical: SizeConfig.getHeight(20),
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(image: AssetImage(AppImages.bottomContainer), fit: BoxFit.cover),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(S.of(context).challengeDetails, style: Theme.of(context).textTheme.labelLarge),
                        SizedBox(height: SizeConfig.getHeight(20)),
                        CustomTextField(
                          label: S.of(context).challengeTitle,
                          hintText: S.of(context).challengeTitle,
                          controller: controller.challengeTitleController,
                          focusNode: controller.challengeTitleFocusNode,
                          nextFocusNode: controller.descriptionFocusNode,
                          validator: controller.validateChallengeTitle,
                          filled: true,
                          fillColor: Color.fromRGBO(25, 25, 25, 0.6),
                          borderColor: AppColors.otpBorderColor,
                          focusedBorderColor: AppColors.otpBorderColor,
                        ),

                        SizedBox(height: SizeConfig.getHeight(15)),
                        CustomTextField(
                          label: S.of(context).description,
                          hintText: S.of(context).description,
                          controller: controller.descriptionController,
                          focusNode: controller.descriptionFocusNode,
                          validator: controller.validateChallengeDescription,
                          filled: true,
                          fillColor: Color.fromRGBO(25, 25, 25, 0.6),
                          borderColor: AppColors.otpBorderColor,
                          focusedBorderColor: AppColors.otpBorderColor,
                        ),

                        SizedBox(height: SizeConfig.getHeight(15)),
                        Obx(
                          () => Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: SizeConfig.getWidth(18),
                              vertical: SizeConfig.getWidth(10),
                            ),
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 3.5,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                              ),
                              itemCount: controller.podCategoriesList.length,
                              itemBuilder: (context, index) {
                                return Obx(() {
                                  final podCategories = controller.podCategoriesList[index];
                                  final isSelected = controller.selectedCategoryIndex.value == index;
                                  return GestureDetector(
                                    onTap: () {
                                      controller.selectCategory(index);
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 10),
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: isSelected ? Colors.orange : Colors.transparent,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: AppColors.white),
                                      ),
                                      child: Text(
                                        podCategories.content,
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          color: isSelected ? AppColors.white : AppColors.white,
                                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  );
                                });
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
                    child: GradientButton(
                      height: 40,
                      text: 'Set Challenge Parameters',
                      onPressed: () {
                        controller.setParams();
                      },
                    ),
                  ),
                ],
              ),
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
