import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/data/model/request_model/daily_check_in_request.dart';
import 'package:sworn_app/data/model/response_model/pending_pot_response.dart';
import 'package:sworn_app/data/model/response_model/success_response_model.dart';
import 'package:sworn_app/domain/repositories/daily_check_in_repository.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';

class ClockInScreenController extends GetxController {
  var goals = <Map<String, dynamic>>[
    {
      'title': '1000 Steps daily',
      'streak': '30/30 days',
      'progress': 1.0,
      'progressText': 'Completed 15/02/2023',
      'status': 'completed',
    },
    {
      'title': 'Drink 2L Water',
      'streak': '30/30 days',
      'progress': 1.0,
      'progressText': 'Completed 15/12/2023',
      'status': 'pending',
    },
    {
      'title': 'Read 20 Pages',
      'streak': '04/30 days',
      'progress': 0.8,
      'progressText': '80% Complete',
      'status': 'grace',
      'graceRemainingHours': 8,
    },
  ].obs;

  var selectedIndex = 0.obs;

  final List<Map<String, String>> tabs = [
    {'title': 'Photo', 'selectedIcon': AppImages.filledCameraIcon, 'unselectedIcon': AppImages.outlineCameraIcon},
    {'title': 'Video', 'selectedIcon': AppImages.filledVideoIcon, 'unselectedIcon': AppImages.outlineVideoIcon},
    {'title': 'Text', 'selectedIcon': AppImages.textIcon, 'unselectedIcon': AppImages.textIcon},
  ];

  final TextEditingController checkInTextController = TextEditingController();
  final dailyCheckInRepo = Get.find<DailyCheckInRepository>();
  final RxBool isLoading = false.obs;

   RxString titleText = ''.obs;
   RxString potId = ''.obs;

  final ImagePicker picker = ImagePicker();
  final Rx<File?> selectedMedia = Rx<File?>(null);

  final Rxn<PendingPotResponseModel> pendingPotResponse = Rxn();
  final RxList<PendingPotData> pendingPotData = RxList();

  Future<void> pickPhoto() async {
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    if (photo != null) selectedMedia.value = File(photo.path);
  }

  Future<void> pickVideo() async {
    final XFile? video = await picker.pickVideo(source: ImageSource.camera);
    if (video != null) selectedMedia.value = File(video.path);
  }

  void onTabSelected(int index) {
    selectedIndex.value = index;
    selectedMedia.value = null;
    checkInTextController.clear();
  }

  Future<void> checkIn(DailyCheckInRequest request,bool fromCheckIn) async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      var result = await dailyCheckInRepo.checkIn(request);

      if (result is ApiSuccess<SuccessResponseModel>) {

        SnackBarUtil.showSuccess(result.data.message ?? '');
        if(fromCheckIn){
          print('if  ');
          await getPendingPot();
        }else{
          print('else ');
          Get.until((_)=>Get.currentRoute==Routes.CHALLENGE_POT_SCREEN);
        }
      } else if (result is ApiFailure<SuccessResponseModel>) {
        Get.until((_)=>Get.currentRoute==Routes.CHALLENGE_POT_SCREEN);
        AppLogger.instance.e(result.error.message);
        SnackBarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackBarUtil.showError('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getPendingPot() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      var result = await dailyCheckInRepo.getPendingPot();

      if (result is ApiSuccess<PendingPotResponseModel>) {
        pendingPotResponse.value = result.data;
        pendingPotData.value = result.data.data ?? [];

        if (pendingPotData.isNotEmpty) {
          final firstItem = pendingPotData.first;
          titleText.value = firstItem.challenge?.title ?? '';
          potId.value = firstItem.potId?.toString() ?? '';
        }
      } else if (result is ApiFailure<PendingPotResponseModel>) {
        AppLogger.instance.e(result.error.message);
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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getPendingPot();
    });
    super.onInit();
  }
}
