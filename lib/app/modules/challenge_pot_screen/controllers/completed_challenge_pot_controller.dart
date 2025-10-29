import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/data/model/response_model/complete_pot_response.dart';
import 'package:sworn_app/domain/repositories/create_pot_repository.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';

class CompletedChallengePotController extends GetxController {

  final isLoading = false.obs;


  final createPotRepo = Get.find<CreatePotRepository>();
  final Rxn<CompletedPotsResponse> completedPotsResponse = Rxn();
  final RxList<CompletedPotItem> completedPotItem = RxList();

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



  Future<void> getCompletedPots() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      var result = await createPotRepo.getCompletedPots();
      if (result is ApiSuccess<CompletedPotsResponse>) {
        completedPotsResponse.value = result.data;

        final random = Random();

        final List<CompletedPotItem> challenges = (result.data.data?.data ?? []).map((item) {
          final config = gradientConfigs[random.nextInt(gradientConfigs.length)];
          item.gradient = config['gradient'] as List<Color>;
          item.categoryBg = config['categoryBg'] as Color;
          item.categoryText = config['categoryText'] as Color;
          return item;
        }).toList();

        completedPotItem.assignAll(challenges);

        AppLogger.instance.e(completedPotItem);
      } else if (result is ApiFailure<CompletedPotsResponse>) {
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
    WidgetsBinding.instance.addPostFrameCallback((v) {
      getCompletedPots();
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

