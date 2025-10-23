import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/data/model/response_model/active_pot_response.dart';
import 'package:sworn_app/domain/repositories/create_pot_repository.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';

class ActiveChallengePotController extends GetxController {

  final isLoading = false.obs;

  final stepOneFormKey = GlobalKey<FormState>();

  final createPotRepo = Get.find<CreatePotRepository>();
  final Rxn<ActivePotsResponse> activePotsResponse = Rxn();
  final RxList<ActivePotItem> activeChallenges = RxList();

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


  Future<void> getActivePot() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      var result = await createPotRepo.getActivePods();
      if (result is ApiSuccess<ActivePotsResponse>) {
        activePotsResponse.value = result.data;

        final random = Random();

        // Already a List<ActivePotItem>, no cast needed
        final List<ActivePotItem> challenges = (result.data.data?.data ?? []).map((item) {
          // Apply gradient configs
          final config = gradientConfigs[random.nextInt(gradientConfigs.length)];
          item.gradient = config['gradient'] as List<Color>;
          item.categoryBg = config['categoryBg'] as Color;
          item.categoryText = config['categoryText'] as Color;
          return item;
        }).toList();

        activeChallenges.assignAll(challenges);

        AppLogger.instance.e(activeChallenges);
      } else if (result is ApiFailure<ActivePotsResponse>) {
        SnackBarUtil.showError(result.error.message);
      }
    } catch (e) {
      AppLogger.instance.e(e);
      SnackBarUtil.showError('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }


  @override
  void onInit() {
    // loadActiveChallenges();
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
