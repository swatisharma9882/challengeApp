import 'package:flutter/material.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/leader_board/leader_board_item_widget.dart';

class LeaderBoardRowWidget extends StatelessWidget {
  const LeaderBoardRowWidget({super.key, required this.restUsers});

  final List<Map<String,dynamic>> restUsers;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: restUsers.length,
      separatorBuilder: (_, __) => SizedBox(height: SizeConfig.getHeight(10)),
      itemBuilder: (context, index) {
        final user = restUsers[index];

        return LeaderboardItemWidget(
          rank: index + 4,
          name: user['name'],
          image: user['image'],
          streakDays: user['streak'],
          points: user['points'],
        );
      },
    );
  }
}
