import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/views/widgets/pot_detail_screen.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/challenge_list_controller.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/data/model/request_model/pot_detail_request.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/challenges/challenges_card_widget.dart';

class ChallengesWidgets extends GetView<ChallengeListController> {
  const ChallengesWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.challengeData.isEmpty) {
        return Center(child: Text('No data found', style: Theme.of(context).textTheme.labelLarge));
      }
      return ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: controller.challengeData.length,
        separatorBuilder: (_, __) => SizedBox(height: SizeConfig.getHeight(30)),
        itemBuilder: (context, index) {
          final challenge = controller.challengeData[index];
          final List<Color> colors = challenge.gradient ??  [Color(0xFFFFFFFF).withValues(alpha: 0.15), Color(0xFFBF00FF).withValues(alpha: 0.15)];
          final Color categoryBg = challenge.categoryBg ?? Colors.black;
          final Color categoryText =  challenge.categoryText  ?? Colors.white;

          return GestureDetector(
            onTap: () async {
              await controller.getPotDetail(challenge.id);

              if (controller.potData.value != null) {
                Get.to(
                  () => PotDetailScreen(
                    potData: controller.potData.value!,
                    categoryText: categoryText,
                    categoryBg:categoryBg,
                    gradient:colors,
                ),
                );
              } else {
                SnackBarUtil.showError("Unable to load pot details");
              }
            },

            child: ChallengeCardWidget(challenge: challenge,
              joinPaid: () async{
                await controller.getPotDetail(challenge.id);

                if (controller.potData.value != null) {
                  Get.toNamed(Routes.POT_PAYMENT_SCREEN, arguments: {
                    'potData': controller.potData.value,
                    'categoryBg': categoryBg,
                    'categoryText': categoryText,
                    'gradient': colors
                  });
                } else {
                  SnackBarUtil.showError("Unable to load pot details");
                }


              },
              joinFree: () {
              final request= PotDetailRequestModel(potId: challenge.id);
                controller.joinFree(request);
              },
            ),
          );
        },
      );
    });
  }
}
