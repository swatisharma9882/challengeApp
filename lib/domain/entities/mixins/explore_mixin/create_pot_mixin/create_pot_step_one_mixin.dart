import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:sworn_app/app/modules/create_pod_screen/views/create_pod_step_2_screen.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/core/utils/route_manager.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';
import 'package:sworn_app/domain/repositories/create_pot_repository.dart';
import 'package:sworn_app/data/model/response_model/pod_categories_response.dart';

mixin CreatePotStepOneMixin  {
  final challengeTitleController = TextEditingController();
  final challengeTitleFocusNode = FocusNode();
  final descriptionController = TextEditingController();
  final descriptionFocusNode = FocusNode();

  final isLoading = false.obs;

  final stepOneFormKey = GlobalKey<FormState>();

  final createPotRepo = Get.find<CreatePotRepository>();
  final Rxn<PodCategoriesResponse> podCategoriesResponse = Rxn();
  final RxList<PodCategoriesData> podCategoriesList = RxList();
  RxnInt selectedCategoryIndex = RxnInt();
  RxnString selectedCategoryId = RxnString();

  selectCategory(int index){
    if (selectedCategoryIndex.value == index) {
      selectedCategoryIndex.value = null;
      selectedCategoryId.value=null;
    } else {
      selectedCategoryIndex.value = index;
      selectedCategoryId.value=podCategoriesList[index].id;
    }
  }
  Future<void> getPotCategories() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      var result = await createPotRepo.getPodCategories();
      if (result is ApiSuccess<PodCategoriesResponse>) {
        podCategoriesList.value = result.data.data;
        podCategoriesResponse.value = result.data;
      } else if (result is ApiFailure<PodCategoriesResponse>) {
        SnackBarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackBarUtil.showError('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  setParams(){

    if (!stepOneFormKey.currentState!.validate()) {
      return;
    }

    if (selectedCategoryIndex.value == null) {
      SnackBarUtil.showError('Please select a category');
      return;
    }

    Get.to(() => CreatePodStepTwoScreenView())?.then((result) {
      if (result == true) {
        Get.back(result: true);
      }
    });

  }

  void createFirstStepClearFields() {
    challengeTitleController.clear();
    descriptionController.clear();
    selectedCategoryIndex.value = null;
    selectedCategoryId.value=null;
  }

}
