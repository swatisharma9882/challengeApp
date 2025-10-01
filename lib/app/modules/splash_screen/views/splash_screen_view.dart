import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/splash_screen/controllers/splash_screen_controller.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/data/datasources/shared_preferences.dart';

class SplashScreenView extends StatefulWidget {
  const SplashScreenView({super.key});

  @override
  State<SplashScreenView> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView>
    with SingleTickerProviderStateMixin {
  final SplashScreenController controller = Get.put(SplashScreenController());

  late AnimationController animationController;
  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    scaleAnimation = Tween<double>(begin: 0.0, end: 5.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final screenHeight = Get.height;

      controller.logoTop.value = screenHeight / 2 - 75;
      controller.opacityLogo.value = 1.0;
      controller.textTop.value = screenHeight / 2 - 60;

      controller.startAnimation(screenHeight);

      Future.delayed(const Duration(seconds: 3), () {
        animationController.forward();
      });

      Future.delayed(const Duration(seconds: 4), () {
        String initialRoute;
        bool loggedIn = AppStorage().getIsUserLoggedIn()??false;
        bool questionsDone = AppStorage().getIsQuestionCompleted()??false;
        print('questionsDone $questionsDone');
        print('loggedIn $loggedIn');
        if (!loggedIn) {
          initialRoute = Routes.ON_BOARD_SCREEN;
        } else if (!questionsDone) {
          initialRoute =Routes.QUESTIONS_SCREEN;
        } else {
          initialRoute = Routes.BOTTOM_NAV_BAR_SCREEN;
        }
        Get.offNamed(initialRoute);
      });
    });
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = Get.width;
    final screenHeight = Get.height;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: scaleAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: scaleAnimation.value,
                child: Container(
                  width: screenWidth,
                  height: screenHeight,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const RadialGradient(
                      colors: [Color(0xe2f8d275), Color(0xffFC9700)],
                      stops: [0.0, 0.025],
                      center: Alignment.center,
                      radius: 8,
                    ),
                  ),
                ),
              );
            },
          ),

          Obx(() => AnimatedPositioned(
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOut,
            top: controller.logoTop.value,
            left: (screenWidth / 2) - 75,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 600),
              opacity: controller.opacityLogo.value,
              child: Image.asset(
                AppImages.logo,
                width: 150,
                height: 150,
              ),
            ),
          )),

          Obx(() => AnimatedPositioned(
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOutBack,
            top: controller.textTop.value,
            left: (screenWidth / 2) - 150,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 600),
              opacity: controller.opacityText.value,
              child: SizedBox(
                width: 300,
                child: Text(
                  'Where promises turn into\nprogress',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 18,fontWeight: FontWeight.w300),
                ),
              ),
            ),
          )),
        ],
      ),
    );
  }
}
