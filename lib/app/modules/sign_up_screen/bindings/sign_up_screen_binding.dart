import 'package:get/get.dart';
import 'package:sworn_app/core/api/api_client.dart';
import 'package:sworn_app/data/repositories_impl/auth_repository_impl.dart';
import 'package:sworn_app/domain/repositories/auth_repository.dart';

import '../controllers/sign_up_screen_controller.dart';

class SignUpScreenBinding extends Bindings {
  @override
  void dependencies() {

    Get.lazyPut<AuthRepository>(
          () => AuthRepositoryImpl(client: Get.find<ApiClient>()),
      fenix: true,
    );
    Get.lazyPut<SignUpScreenController>(
      () => SignUpScreenController(),
    );
  }
}
