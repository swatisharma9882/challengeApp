import 'package:flutter/material.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/presentation/widgets/common_layout.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/leader_board/avatar_stack_widget.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/leader_board/leader_board_progress_widget.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/leader_board/leader_board_row_widget.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/leader_board/podium_widget.dart';

class LeaderBoardInnerWidget extends StatelessWidget {
  const LeaderBoardInnerWidget({super.key, required this.leaderboardUsers});
  final Map<String, dynamic> leaderboardUsers;

  @override
  Widget build(BuildContext context) {
    final users = leaderboardUsers['users'] as List<Map<String, dynamic>>;
    final topUsers = users.take(3).toList();
    final restUsers = users.length > 3
        ? users.sublist(3, users.length > 10 ? 10 : users.length)
        : <Map<String, dynamic>>[];
    return CommonLayout(
      headerTitle: S.of(context).leaderboard,
      boldWords: [S.of(context).leaderboard],
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(30)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: SizeConfig.getHeight(20)),
            Text(
              leaderboardUsers['title'],
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            SizedBox(height: SizeConfig.getHeight(12)),
            Text(
              S.of(context).potSplitWith,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w400),
            ),
            SizedBox(height: SizeConfig.getHeight(5)),
            AvatarStack(
              imageUrls: leaderboardUsers['users'].map<String>((u) => u['image'] as String).toList(),
              avatarSize: SizeConfig.getWidth(40),
              overlap: 20,
              height: SizeConfig.getHeight(36),
            ),
            SizedBox(height: SizeConfig.getHeight(15)),
            Text(S.of(context).performanceBased, style: Theme.of(context).textTheme.bodySmall),
            SizedBox(height: SizeConfig.getHeight(10)),
            ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: users.length,
              itemBuilder: (context, index) {
                return LeaderboardProgressWidget(
                  user: users[index],
                  totalPrice: (leaderboardUsers['totalPrice'] as num).toDouble(),
                );
              },
              separatorBuilder: (context, index) => SizedBox(height: SizeConfig.getHeight(8)),
            ),
            SizedBox(height: SizeConfig.getHeight(40)),
            Container(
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
                  PodiumWidget(topUsers: topUsers),
                  LeaderBoardRowWidget(restUsers: restUsers),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(20)),
          ],
        ),
      ),
    );
  }
}
