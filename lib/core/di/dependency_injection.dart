import 'package:get/get.dart';
import 'package:sworn_app/app/modules/clock_in_screen/controllers/clock_in_screen_controller.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/challenge_list_controller.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/community_post_controller.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/explore_screen_controller.dart';
import 'package:sworn_app/app/modules/home_screen/controllers/home_screen_controller.dart';
import 'package:sworn_app/app/modules/profile_screen/controllers/profile_screen_controller.dart';
import 'package:sworn_app/core/api/api_client.dart';
import 'package:sworn_app/data/repositories_impl/auth_repository_impl.dart';
import 'package:sworn_app/data/repositories_impl/create_pot_repository_impl.dart';
import 'package:sworn_app/data/repositories_impl/daily_check_in_repository_impl.dart';
import 'package:sworn_app/data/repositories_impl/join_pot_repository_impl.dart';
import 'package:sworn_app/domain/repositories/auth_repository.dart';
import 'package:sworn_app/domain/repositories/create_pot_repository.dart';
import 'package:sworn_app/domain/repositories/daily_check_in_repository.dart';
import 'package:sworn_app/domain/repositories/join_pot_repository.dart';

class DependencyInjection {
  static void init() {
    ///Api Client
    Get.put<ApiClient>(ApiClient());

    ///AuthRepository repo
    Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl(client: Get.find<ApiClient>()), fenix: true);

    ///CreatePot  repo
    Get.lazyPut<CreatePotRepository>(() => CreatePotRepositoryImpl(client: Get.find<ApiClient>()), fenix: true);

    ///checkIn  repo
    Get.lazyPut<DailyCheckInRepository>(() => DailyCheckInRepositoryImpl(client: Get.find<ApiClient>()), fenix: true);

    ///joinPot  repo
    Get.lazyPut<JoinPotRepository>(() => JoinPotRepositoryImpl(client: Get.find<ApiClient>()), fenix: true);


    ///Home controller
    Get.lazyPut<HomeScreenController>(() => HomeScreenController(), fenix: true);

    ///Profile controller
    Get.lazyPut<ProfileScreenController>(() => ProfileScreenController(), fenix: true);

    ///ClockIn controller
    Get.lazyPut<ClockInScreenController>(() => ClockInScreenController(), fenix: true);

    ///Explore controller
    Get.lazyPut<ExploreScreenController>(() => ExploreScreenController(), fenix: true);

    ///Explore Challenge List controller
    Get.lazyPut<ChallengeListController>(() => ChallengeListController(), fenix: true);

    ///Explore Community Post controller
    Get.lazyPut<CommunityPostController>(() => CommunityPostController(), fenix: true);

  }
}
