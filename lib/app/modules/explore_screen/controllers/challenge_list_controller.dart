import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/data/model/request_model/pot_detail_request.dart';
import 'package:sworn_app/data/model/response_model/challenge_list_response.dart';
import 'package:sworn_app/data/model/response_model/pod_detail_response.dart';
import 'package:sworn_app/data/model/response_model/success_response_model.dart';
import 'package:sworn_app/domain/repositories/create_pot_repository.dart';
import 'package:sworn_app/domain/repositories/join_pot_repository.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';

class ChallengeListController extends GetxController {
  final isLoading = false.obs;

  final createPotRepo = Get.find<CreatePotRepository>();
  final joinPotRepo = Get.find<JoinPotRepository>();
  final Rxn<ChallengeListResponse> challengeListResponse = Rxn();
  final RxList<ChallengeData> challengeData = RxList();
  final Rxn<GetPotDetailResponseModel> podDetailResponse = Rxn();
  final Rxn<PotData> potData = Rxn();

  Future<void> getChallengeData() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      var result = await createPotRepo.getChallenge();
      if (result is ApiSuccess<ChallengeListResponse>) {
        challengeListResponse.value = result.data;

        final random = Random();

        final List<ChallengeData> challenges = (result.data.data).map((item) {
          final config = AppColors.gradientConfigs[random.nextInt(AppColors.gradientConfigs.length)];
          item.gradient = config['gradient'] as List<Color>;
          item.categoryBg = config['categoryBg'] as Color;
          item.categoryText = config['categoryText'] as Color;
          return item;
        }).toList();

        challengeData.assignAll(challenges);
      } else if (result is ApiFailure<ChallengeListResponse>) {
        SnackBarUtil.showError(result.error.message);
      }
    } catch (e) {
      AppLogger.instance.e(e);
      SnackBarUtil.showError('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getPotDetail(String podId) async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      PotDetailRequestModel request = PotDetailRequestModel(potId: podId);

      var result = await createPotRepo.getPotDetails(request);

      AppLogger.instance.e(result);
      if (result is ApiSuccess<GetPotDetailResponseModel>) {
        podDetailResponse.value = result.data;
        potData.value = result.data.data;
      } else if (result is ApiFailure<GetPotDetailResponseModel>) {
        AppLogger.instance.e(result.error.message);
        SnackBarUtil.showError(result.error.message);
      }
    } catch (e) {
      AppLogger.instance.e('Error: $e');
      SnackBarUtil.showError('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> joinFree(PotDetailRequestModel request) async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      var result = await joinPotRepo.joinPotFree(request);

      if (result is ApiSuccess<SuccessResponseModel>) {
        SnackBarUtil.showSuccess(result.data.message ?? '');
      } else if (result is ApiFailure<SuccessResponseModel>) {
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
    WidgetsBinding.instance.addPostFrameCallback((v) {
      getChallengeData();
    });
    super.onInit();
  }
}
