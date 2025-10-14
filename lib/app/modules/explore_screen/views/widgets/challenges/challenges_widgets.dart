import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/explore_screen_controller.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/challenges/challenges_list_widget.dart';

class ChallengesWidgets extends GetView<ExploreScreenController> {
  const ChallengesWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeConfig.getHeight(400),
      child: ListView.separated(
        // physics: NeverScrollableScrollPhysics(),
        // shrinkWrap: true,
        itemCount: controller.communityChallenges.length,
        separatorBuilder: (_, __) => SizedBox(height: SizeConfig.getHeight(30)),
        itemBuilder: (context, index) {
          final challenge = controller.communityChallenges[index];
          return ChallengeCardWidget(challenge: challenge);
        },
      ),
    );

  }
}
