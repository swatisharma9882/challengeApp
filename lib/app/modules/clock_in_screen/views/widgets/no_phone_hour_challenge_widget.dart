import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/clock_in_screen/controllers/clock_in_screen_controller.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/data/model/request_model/daily_check_in_request.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/comman_tab_selector.dart';
import 'package:sworn_app/presentation/widgets/common_icon_text_row.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class NoPhoneHourChallengeWidget extends GetView<ClockInScreenController> {
  final String? title;
  final String? potId;
  const NoPhoneHourChallengeWidget({super.key, this.title,this.potId});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.getWidth(450),
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20), vertical: SizeConfig.getHeight(20)),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white.withValues(alpha: 0.05), Theme.of(context).primaryColor.withValues(alpha: 0.3)],
          stops: const [0.0, 1.0],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          IconTextRow(
            iconPath: AppImages.trophyIcon,
            iconSize: SizeConfig.getHeight(21),
            text: title ?? "",
            spacing: SizeConfig.getWidth(5),
            textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: SizeConfig.getHeight(20)),
          CustomTabSelector(
            selectedIndex: controller.selectedIndex,
            tabs: controller.tabs,
            onTabSelected: controller.onTabSelected,
            verticalPadding: SizeConfig.getHeight(8),
            horizontalPadding: SizeConfig.getWidth(16),
            showIcon: true,
          ),

          SizedBox(height: SizeConfig.getHeight(50)),

          Obx(() {
            switch (controller.selectedIndex.value) {
              case 0:
                return Column(
                  children: [
                    SvgPicture.asset(AppImages.cameraBroken, height: SizeConfig.getHeight(79)),
                    SizedBox(height: SizeConfig.getHeight(10)),
                    Text(
                      S.of(context).takeAPhoto,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: SizeConfig.getHeight(5)),
                    Text(
                      S.of(context).captureProofOfYourProgress,
                      style: Theme.of(
                        context,
                      ).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w300, color: AppColors.white),
                    ),
                    SizedBox(height: SizeConfig.getHeight(25)),
                    GestureDetector(
                      onTap: controller.pickPhoto,
                      child: Container(
                        width: SizeConfig.getWidth(180),
                        height: SizeConfig.getHeight(37),
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: AppColors.white),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              AppImages.outlineCameraIcon,
                              colorFilter: const ColorFilter.mode(AppColors.blackLight, BlendMode.srcIn),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              S.of(context).openCamera,
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600, color: AppColors.blackLight),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: SizeConfig.getHeight(20)),
                    Obx(() {
                      if (controller.selectedMedia.value == null) return const SizedBox.shrink();
                      return Image.file(controller.selectedMedia.value!, height: 120, width: 120, fit: BoxFit.cover);
                    }),
                  ],
                );

              case 1:
                return Column(
                  children: [
                    SvgPicture.asset(AppImages.outlineVideoIcon, height: SizeConfig.getHeight(79)),
                    SizedBox(height: SizeConfig.getHeight(10)),
                    Text(
                      S.of(context).recordAVideo,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: SizeConfig.getHeight(5)),
                    Text(
                      S.of(context).captureProofOfYourProgress,
                      style: Theme.of(
                        context,
                      ).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w300, color: AppColors.white),
                    ),
                    SizedBox(height: SizeConfig.getHeight(25)),
                    GestureDetector(
                      onTap: controller.pickVideo,
                      child: Container(
                        width: SizeConfig.getWidth(180),
                        height: SizeConfig.getHeight(37),
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: AppColors.white),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              AppImages.outlineVideoIcon,
                              colorFilter: const ColorFilter.mode(AppColors.blackLight, BlendMode.srcIn),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              S.of(context).openCamera,
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600, color: AppColors.blackLight),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Obx(() {
                      if (controller.selectedMedia.value == null) return const SizedBox.shrink();
                      return Container(
                        height: 120,
                        width: 120,
                        color: Colors.black26,
                        child: const Center(child: Icon(Icons.videocam, color: Colors.white)),
                      );
                    }),
                  ],
                );

              case 2:
                return Column(
                  children: [
                    SvgPicture.asset(AppImages.textIcon, height: SizeConfig.getHeight(65)),
                    SizedBox(height: SizeConfig.getHeight(8)),
                    Text(
                      S.of(context).writeAboutYouProgress,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: SizeConfig.getHeight(5)),
                    Text(
                      S.of(context).shareYourJourneyWithWords,
                      style: Theme.of(
                        context,
                      ).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w300, color: AppColors.white),
                    ),
                    SizedBox(height: SizeConfig.getHeight(15)),
                    TextField(
                      controller:controller.checkInTextController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.transparent,
                        hintText: S.of(context).writeHere,
                        hintStyle: TextStyle(color: AppColors.lightestGrey),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: AppColors.lightestGrey, width: 1),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.white, width: 1.5),
                        ),
                      ),
                    ),
                  ],
                );

              default:
                return const SizedBox.shrink();
            }
          }),

          SizedBox(height: SizeConfig.getHeight(50)),

          SizedBox(
            width: SizeConfig.getWidth(340),
            child: Text(
              S.of(context).theOnlyImpossibleJourneyIsTheOneYouNeverBegin,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: SizeConfig.getHeight(30)),

          GradientButton(
            onPressed: () {
              AppLogger.instance.e(controller.checkInTextController.text);

              final request = DailyCheckInRequest(
                  text: controller.checkInTextController.text.trim(), potId:potId??'' ,post: controller.selectedMedia.value?.path
                  // description: controller.descriptionController.text.trim(),
                  // challengeCategory: controller.selectedCategoryId.value ?? '',
                  // duration: int.parse(controller.durationController.text.trim()), // corrected
                  // amount: int.parse(controller.buyAmountController.text.trim()),
                  // minParticipants: int.parse(controller.minParticipantsController.text.trim()),
                  // maxParticipants: int.parse(controller.maxParticipantsController.text.trim()),
                  // payout: controller.selectedPayoutStructure.value,
                  // image: controller.selectedMedia.value?.path,
                  // rules: rules,
                  // isPaid: true,
                  // makeChallenge: controller.isChecked.value == false ? "public" : "private",
                  // startDate:parsedDate, potId: ''
              );
              controller.checkIn(request);
            },
            text: S.of(context).completeCheckin,
            height: SizeConfig.getHeight(50),
            borderRadius: 8,
          ),
        ],
      ),
    );
  }
}
