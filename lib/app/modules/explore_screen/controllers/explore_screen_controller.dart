import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/challenge_list_controller.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/community_post_controller.dart';
import 'package:sworn_app/domain/entities/mixins/explore_mixin/leader_board_row_mixin.dart';

class ExploreScreenController extends GetxController with LeaderBoardRowMixin {
  var selectedIndex = 0.obs;

  final List<Map<String, String>> tabs = [
    {'title': 'Challenges'},
    {'title': 'Community'},
    {'title': 'Leaderboards'},
  ];

  final ChallengeListController challengeListController = Get.find();
  final CommunityPostController communityPostController = Get.find();

  @override
  void onInit() {
    super.onInit();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchDataForTab(0);
    });
  }

  void onTabChanged(int index) {
    if (selectedIndex.value == index) {
      _fetchDataForTab(index);
      return;
    }

    selectedIndex.value = index;
    _fetchDataForTab(index);
  }

  void _fetchDataForTab(int index) {
    switch (index) {
      case 0:
        debugPrint('Fetching Challenge List Data...');
        challengeListController.getChallengeData();
        break;

      case 1:
        debugPrint('Fetching Community Posts...');
        communityPostController.getCommunityPosts();
        break;

      case 2:
        debugPrint('Fetching Leaderboards...');
        break;
    }
  }
}
