import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/community_post_controller.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/explore_screen_controller.dart';
import 'package:sworn_app/app/modules/home_screen/views/widgets/feed_post_card.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class CommunityPostWidget extends GetView<CommunityPostController> {
  const CommunityPostWidget ({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
        () {
      return  Padding(
          padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20)),
          child: ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final communityPost = controller.communityItem[index];
              return FeedPostCard(communityPost: communityPost);
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: SizeConfig.getHeight(25));
            },
            itemCount: controller.communityItem.length,
          ),
        );
      },
    );
  }
}
