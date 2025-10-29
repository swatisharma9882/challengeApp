import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/challenge_list_controller.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/explore_screen_controller.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/challenges/challenges_list_widget.dart';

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
          return ChallengeCardWidget(challenge: challenge);
        },
      );
    });
  }
}
