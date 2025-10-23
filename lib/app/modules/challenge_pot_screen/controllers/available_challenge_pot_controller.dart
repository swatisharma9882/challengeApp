import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/data/model/response_model/active_pot_response.dart';
import 'package:sworn_app/domain/repositories/create_pot_repository.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';

class AvailableChallengePotController extends GetxController {

  final isLoading = false.obs;

  final stepOneFormKey = GlobalKey<FormState>();

  final createPotRepo = Get.find<CreatePotRepository>();
  final Rxn<ActivePotsResponse> podCategoriesResponse = Rxn();
  // final RxList<PodCategoriesData> podCategoriesList = RxList();

  final List<Map<String, dynamic>> gradientConfigs = [
    {
      'gradient': [
        Color(0xFFFFFFFF).withValues(alpha: 0.15),
        Color(0xff76FF68).withValues(alpha: 0.15)
      ],
      'categoryBg': Color(0xFFCDFFC8),
      'categoryText': Color(0xFF00B834),
    },
    {
      'gradient': [
        Color(0xFFFFFFFF).withValues(alpha: 0.15),
        Color(0xFF3F00ED).withValues(alpha: 0.15)
      ],
      'categoryBg': Color(0xFFC7DCFF),
      'categoryText': Color(0xFF004DFF),
    },
    {
      'gradient': [
        Color(0xFFFFFFFF).withValues(alpha: 0.15),
        Color(0xFFFF1F87).withValues(alpha: 0.15)
      ],
      'categoryBg': Color(0xFFFFD9EA),
      'categoryText': Color(0xFFFF0479),
    },
    {
      'gradient': [
        Color(0xFFFFFFFF).withValues(alpha: 0.15),
        Color(0xFFBF00FF).withValues(alpha: 0.15)
      ],
      'categoryBg': Color(0xFFE9D7FF),
      'categoryText': Color(0xFF8A38F5),
    },
  ];

  final List<Map<String, dynamic>> availableChallenges = [];

  void loadCompletedChallenges() {
    final List<Map<String, dynamic>> data = [
      {
        'title': '75 Hard Challenge',
        'image': AppImages.challengeImage,
        'category': 'Fitness',
        'desc': 'Discipline with workouts & reading',
        'days': 75,
        'users': 1247,
        'isFree': true,
      },
      {
        'title': '30-Day Reading Sprint',
        'image': AppImages.challengeImage,
        'category': 'Reading',
        'desc': 'Read 30 mins daily',
        'days': 30,
        'users': 856,
        'isFree': true,
      },
      {
        'title': 'Millionaire Morning Routine',
        'image': AppImages.challengeImage,
        'category': 'Productivity',
        'desc': 'Wake early & meditate',
        'days': 21,
        'users': 432,
        'isFree': false,
        'price': 9.99,
      },
      {
        'title': 'No Social Media Week',
        'image': AppImages.challengeImage,
        'category': 'Mindfulness',
        'desc': 'Stay offline for a week',
        'days': 7,
        'users': 658,
        'isFree': true,
      },
      {
        'title': '75 Hard Challenge',
        'image': AppImages.challengeImage,
        'category': 'Fitness',
        'desc': 'Discipline with workouts & reading',
        'days': 75,
        'users': 1247,
        'isFree': true,
      },
      {
        'title': '30-Day Reading Sprint',
        'image': AppImages.challengeImage,
        'category': 'Reading',
        'desc': 'Read 30 mins daily',
        'days': 30,
        'users': 856,
        'isFree': true,
      },
      {
        'title': 'Millionaire Morning Routine',
        'image': AppImages.challengeImage,
        'category': 'Productivity',
        'desc': 'Wake early & meditate',
        'days': 21,
        'users': 432,
        'isFree': false,
        'price': 9.99,
      },
      {
        'title': 'No Social Media Week',
        'image': AppImages.challengeImage,
        'category': 'Mindfulness',
        'desc': 'Stay offline for a week',
        'days': 7,
        'users': 658,
        'isFree': true,
      },
    ];


    final random = Random();
    for (var challenge in data) {
      final config = gradientConfigs[random.nextInt(gradientConfigs.length)];

      challenge['gradient'] = config['gradient'];
      challenge['categoryBg'] = config['categoryBg'];
      challenge['categoryText'] = config['categoryText'];
    }

    availableChallenges.assignAll(data);
  }

  Future<void> getActivePot() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      var result = await createPotRepo.getActivePods();
      if (result is ApiSuccess<ActivePotsResponse>) {
        // podCategoriesList.value = result.data.data;
        podCategoriesResponse.value = result.data;
      } else if (result is ApiFailure<ActivePotsResponse>) {
        SnackBarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackBarUtil.showError('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }




  @override
  void onInit() {
    loadCompletedChallenges();
    WidgetsBinding.instance.addPostFrameCallback((v) {
      getActivePot();
    });
    super.onInit();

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

