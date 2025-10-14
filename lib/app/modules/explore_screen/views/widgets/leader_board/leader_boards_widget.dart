import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/leader_board/leader_board_inner_widget.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/explore_screen_controller.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/leader_board/leader_board_challenge_widget.dart';

class LeaderBoardsWidget extends GetView<ExploreScreenController> {
  const LeaderBoardsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            print('hjj$index');
            Get.to(() => LeaderBoardInnerWidget(leaderboardUsers: controller.leaderboardUsers[index]));
          },
          child: LeaderBoardChallengeWidget(leaderboardUsers: controller.leaderboardUsers[index]),
        );
      },
      separatorBuilder: (context, index) {
        return SizedBox(height: SizeConfig.getHeight(25));
      },
      itemCount: 2,
    );
  }
}
