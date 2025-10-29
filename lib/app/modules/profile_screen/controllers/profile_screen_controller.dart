import 'package:get/get.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/app/services/google_signin_service.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/model/response_model/success_response_model.dart';
import 'package:sworn_app/domain/repositories/auth_repository.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';

class ProfileScreenController extends GetxController {
  final selectedTab = 0.obs;
  final isLoading = false.obs;

  final List<Map<String, String>> profileTabs = [
    {'title': 'Overview'},
    {'title': 'Badges'},
    {'title': 'History'},
  ];

  final Rxn<SuccessResponseModel> successResponseModel = Rxn();
  final authRepo = Get.find<AuthRepository>();

  Future<void> logout() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      GoogleSignInService.signOut();

      var result = await authRepo.logout();
      if (result is ApiSuccess<SuccessResponseModel>) {
        successResponseModel.value = result.data;

        SnackBarUtil.showSuccess(result.data.message ?? "");
        Get.offAllNamed(Routes.SIGN_IN_SCREEN);
      } else if (result is ApiFailure<SuccessResponseModel>) {
        SnackBarUtil.showError(result.error.message);
      }
    } catch (e) {
      await Future.delayed(Duration.zero);
      SnackBarUtil.showError(' Error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
