import 'package:get/get.dart';

import '../modules/bottom_nav_bar_screen/bindings/bottom_nav_bar_screen_binding.dart';
import '../modules/bottom_nav_bar_screen/views/bottom_nav_bar_screen_view.dart';
import '../modules/challenge_pot_screen/bindings/challenge_pot_screen_binding.dart';
import '../modules/challenge_pot_screen/views/challenge_pot_screen_view.dart';
import '../modules/clock_in_screen/bindings/clock_in_screen_binding.dart';
import '../modules/clock_in_screen/views/clock_in_screen_view.dart';
import '../modules/create_pod_screen/bindings/create_pod_screen_binding.dart';
import '../modules/create_pod_screen/views/create_pod_screen_view.dart';
import '../modules/explore_screen/bindings/explore_screen_binding.dart';
import '../modules/explore_screen/views/explore_screen_view.dart';
import '../modules/home_screen/bindings/home_screen_binding.dart';
import '../modules/home_screen/views/home_screen_view.dart';
import '../modules/on_board_screen/bindings/on_board_screen_binding.dart';
import '../modules/on_board_screen/views/on_board_screen_view.dart';
import '../modules/pot_payment_screen/bindings/pot_payment_screen_binding.dart';
import '../modules/pot_payment_screen/views/pot_payment_screen_view.dart';
import '../modules/profile_screen/bindings/profile_screen_binding.dart';
import '../modules/profile_screen/views/profile_screen_view.dart';
import '../modules/questions_screen/bindings/questions_screen_binding.dart';
import '../modules/questions_screen/views/questions_screen_view.dart';
import '../modules/sign_in_screen/bindings/sign_in_screen_binding.dart';
import '../modules/sign_in_screen/views/sign_in_screen_view.dart';
import '../modules/sign_up_screen/bindings/sign_up_screen_binding.dart';
import '../modules/sign_up_screen/views/sign_up_screen_view.dart';
import '../modules/splash_screen/bindings/splash_screen_binding.dart';
import '../modules/splash_screen/views/splash_screen_view.dart';
import '../modules/verify_otp_screen/bindings/verify_otp_screen_binding.dart';
import '../modules/verify_otp_screen/views/verify_otp_screen_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: _Paths.ON_BOARD_SCREEN,
      page: () => const OnBoardScreenView(),
      binding: OnBoardScreenBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_IN_SCREEN,
      page: () => const SignInScreenView(),
      binding: SignInScreenBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_UP_SCREEN,
      page: () => const SignUpScreenView(),
      binding: SignUpScreenBinding(),
    ),
    GetPage(
      name: _Paths.VERIFY_OTP_SCREEN,
      page: () => const VerifyOtpScreenView(),
      binding: VerifyOtpScreenBinding(),
    ),
    GetPage(
      name: _Paths.QUESTIONS_SCREEN,
      page: () => const QuestionsScreenView(),
      binding: QuestionsScreenBinding(),
    ),
    GetPage(
      name: _Paths.HOME_SCREEN,
      page: () => const HomeScreenView(),
      binding: HomeScreenBinding(),
    ),
    GetPage(
      name: _Paths.BOTTOM_NAV_BAR_SCREEN,
      page: () => const BottomNavBarScreenView(),
      binding: BottomNavBarScreenBinding(),
    ),
    GetPage(
      name: _Paths.CLOCK_IN_SCREEN,
      page: () => const ClockInScreenView(),
      binding: ClockInScreenBinding(),
    ),
    GetPage(
      name: _Paths.EXPLORE_SCREEN,
      page: () => const ExploreScreenView(),
      binding: ExploreScreenBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE_SCREEN,
      page: () => const ProfileScreenView(),
      binding: ProfileScreenBinding(),
    ),
    GetPage(
      name: _Paths.CREATE_POD_SCREEN,
      page: () => const CreatePodStepOneScreenView(),
      binding: CreatePodScreenBinding(),
    ),
    GetPage(
      name: _Paths.CHALLENGE_POT_SCREEN,
      page: () => const ChallengePotScreenView(),
      binding: ChallengePotScreenBinding(),
    ),
    GetPage(
      name: _Paths.POT_PAYMENT_SCREEN,
      page: () => const PotPaymentScreenView(),
      binding: PotPaymentScreenBinding(),
    ),
  ];
}
