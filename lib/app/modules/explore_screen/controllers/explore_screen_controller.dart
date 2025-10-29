import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/challenge_list_controller.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/community_post_controller.dart';
import 'package:sworn_app/domain/entities/mixins/explore_mixin/leader_board_row_mixin.dart';

class ExploreScreenController extends GetxController with LeaderBoardRowMixin {

  var selectedIndex = 0.obs;

  final List<Map<String, String>> tabs = [
    {
      'title': 'Challenges',
    },
    {
      'title': 'Community',
    },
    {
      'title': 'Leaderboards',

    },
  ];

  final ChallengeListController challengeListController = Get.find();
  final CommunityPostController communityPostController = Get.find();


  @override
  void onInit() {
    super.onInit();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      challengeListController.getChallengeData();
    });
  }

  @override
  void onReady() {
    challengeListController.getChallengeData();
    super.onReady();
  }



}
