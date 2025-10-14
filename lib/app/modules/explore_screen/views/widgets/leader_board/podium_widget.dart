import 'package:flutter/material.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/leader_board/podium_top_user_widget.dart';

class PodiumWidget extends StatelessWidget {
  const PodiumWidget({super.key, required this.topUsers});
  final List<Map<String,dynamic>> topUsers;


  @override
  Widget build(BuildContext context) {

    return Stack(
      alignment: Alignment.center,
      children: [
        PodiumTopUserWidget(
          name: topUsers[0]['name'],
          image: topUsers[0]['image'],
          points: topUsers[0]['points'],
          podiumImage: AppImages.firstPosition,
          bottom: 0,
        ),
        PodiumTopUserWidget(
          name: topUsers[1]['name'],
          image: topUsers[1]['image'],
          points: topUsers[1]['points'],
          podiumImage: AppImages.secondPosition,
          left: SizeConfig.getWidth(65),
          bottom: SizeConfig.getHeight(25),
        ),
        PodiumTopUserWidget(
          name: topUsers[2]['name'],
          image: topUsers[2]['image'],
          points: topUsers[2]['points'],
          podiumImage: AppImages.threePosition,
          right: SizeConfig.getWidth(65),
          bottom: SizeConfig.getHeight(20),
        ),
      ],
    );
  }
}
