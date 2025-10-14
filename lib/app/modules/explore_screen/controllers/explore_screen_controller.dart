import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/domain/entities/mixins/explore_mixin/challenge_pots_mixin/active_challenge_pots_mixin.dart';
import 'package:sworn_app/domain/entities/mixins/explore_mixin/challenge_pots_mixin/challenge_pots_mixin.dart';
import 'package:sworn_app/domain/entities/mixins/explore_mixin/challenge_pots_mixin/completed_challenge_pots_mixin.dart';
import 'package:sworn_app/domain/entities/mixins/explore_mixin/community_mixin.dart';
import 'package:sworn_app/domain/entities/mixins/explore_mixin/explore_challenges_mixin.dart';
import 'package:sworn_app/domain/entities/mixins/explore_mixin/leader_board_row_mixin.dart';

class ExploreScreenController extends GetxController with ExploreChallengesMixin,LeaderBoardRowMixin,CommunityMixin,ChallengePotsMixin,ActiveChallengePotsMixin,CompletedChallengePotsMixin {

  var selectedIndex = 0.obs;

  final PageController pageController = PageController();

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


  @override
  void onInit() {
    super.onInit();
    loadChallenges();
    loadActiveChallenges();
    loadCompletedChallenges();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

}
