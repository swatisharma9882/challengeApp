import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sworn_app/core/themes/images.dart';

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
    {
      'title': 'Photo',
      'selectedIcon': AppImages.filledCameraIcon,
      'unselectedIcon': AppImages.outlineCameraIcon,
    },
    {
      'title': 'Video',
      'selectedIcon': AppImages.filledVideoIcon,
      'unselectedIcon': AppImages.outlineVideoIcon,
    },
    {
      'title': 'Text',
      'selectedIcon': AppImages.textIcon,
      'unselectedIcon': AppImages.textIcon,
    },
  ];


  final ImagePicker picker = ImagePicker();
  final Rx<File?> selectedMedia = Rx<File?>(null);

  Future<void> pickPhoto() async {
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    if (photo != null) selectedMedia.value = File(photo.path);
  }

  Future<void> pickVideo() async {
    final XFile? video = await picker.pickVideo(source: ImageSource.camera);
    if (video != null) selectedMedia.value = File(video.path);
  }





  final count = 0.obs;
  @override
  void onInit() {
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

  void increment() => count.value++;
}
