import 'package:flutter/material.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/presentation/widgets/common_icon_text_row.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/leader_board/podium_widget.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/leader_board/leader_board_row_widget.dart';

class LeaderBoardChallengeWidget extends StatelessWidget {
  const LeaderBoardChallengeWidget({super.key, required this.leaderboardUsers});
  final Map<String, dynamic> leaderboardUsers;
  @override
  Widget build(BuildContext context) {
    final users = leaderboardUsers['users'] as List<Map<String, dynamic>>;
    final topUsers = users.take(3).toList();
    final restUsers = users.length > 3
        ? users.sublist(3, users.length > 5 ? 5 : users.length)
        : <Map<String, dynamic>>[];
    return Container(
      width: SizeConfig.getWidth(450),
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20), vertical: SizeConfig.getHeight(20)),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primaryMid.withValues(alpha: 0.5),
            Color(0xff48400D),
            Color(0xff322B09),
            Color(0xff1C1905),
            Color(0xff000000),
          ],
          stops: [0.0, 0.3, 0.4, 0.7, 1.0],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          IconTextRow(
            iconPath: AppImages.trophyIcon,
            iconSize: SizeConfig.getHeight(22),
            text: leaderboardUsers['title'],
            spacing: SizeConfig.getWidth(5),
            textStyle: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, color: AppColors.yellowLightest),
          ),
          SizedBox(height: SizeConfig.getHeight(10)),
          PodiumWidget(topUsers: topUsers),
          LeaderBoardRowWidget(restUsers: restUsers),
        ],
      ),
    );
  }
}
