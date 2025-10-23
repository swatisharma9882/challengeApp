import 'package:get/get.dart';
import 'package:sworn_app/core/api/api_client.dart';
import 'package:sworn_app/data/repositories_impl/auth_repository_impl.dart';
import 'package:sworn_app/data/repositories_impl/create_pot_repository_impl.dart';
import 'package:sworn_app/domain/repositories/auth_repository.dart';
import 'package:sworn_app/domain/repositories/create_pot_repository.dart';

class DependencyInjection {
  static void init() {
    Get.put<ApiClient>(ApiClient());
    Get.lazyPut<AuthRepository>(
          () => AuthRepositoryImpl(client: Get.find<ApiClient>()),
      fenix: true,
    );

    ///CreatePot  repo
    Get.lazyPut<CreatePotRepository>(
          () => CreatePotRepositoryImpl(client: Get.find<ApiClient>()),
      fenix: true,
    );

  }
}