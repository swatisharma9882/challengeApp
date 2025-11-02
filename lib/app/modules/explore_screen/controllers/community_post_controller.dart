import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/data/model/response_model/community_post_response.dart';
import 'package:sworn_app/domain/repositories/create_pot_repository.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';

class CommunityPostController extends GetxController {
  final isLoading = false.obs;

  final createPotRepo = Get.find<CreatePotRepository>();
  final Rxn<CommunityPostResponseModel> communityPostResponse = Rxn();
  final RxList<CommunityItem> communityItem = RxList();

  Future<void> getCommunityPosts() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      var result = await createPotRepo.getCommunityPosts();
      if (result is ApiSuccess<CommunityPostResponseModel>) {
        communityPostResponse.value = result.data;
        communityItem.value = result.data.data?.data ?? [];
      } else if (result is ApiFailure<CommunityPostResponseModel>) {
        SnackBarUtil.showError(result.error.message);
      }
    } catch (e) {
      AppLogger.instance.e('Error: $e');
      SnackBarUtil.showError('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    WidgetsBinding.instance.addPostFrameCallback((v) {
      getCommunityPosts();
    });
    super.onInit();
  }
}
