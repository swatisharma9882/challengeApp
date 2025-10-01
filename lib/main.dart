import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sworn_app/core/di/dependency_injection.dart';
import 'package:sworn_app/core/themes/app_theme.dart';
import 'package:sworn_app/core/utils/local_service.dart';
import 'package:sworn_app/data/datasources/shared_preferences.dart';
import 'package:sworn_app/firebase_options.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'app/routes/app_pages.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
  );

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: Colors.black,
    systemNavigationBarIconBrightness: Brightness.light,
  ));

  await AppStorage().init();
  final localeService = Get.put(LocaleService());

  runApp( MyApp(localeService));
  await _initServices();
}


Future<void> _initServices() async {
  DependencyInjection.init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
}

class MyApp extends StatelessWidget {
  final LocaleService localeService;

  const MyApp(this.localeService,{super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final mediaQuery = MediaQuery.of(context);
    return  MediaQuery(
        data: mediaQuery.copyWith(textScaler: TextScaler.noScaling),
        child:  GetMaterialApp(
            title: "Sworn App",
            debugShowCheckedModeBanner: false,
            theme: AppTheme.darkTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.system,
            locale: localeService.getLocale(),
            fallbackLocale: const Locale('en'),
            supportedLocales: const [Locale('en')],
            localizationsDelegates: [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            initialRoute: AppPages.INITIAL,
            getPages: AppPages.routes,
          builder: (context, child) {
            return SafeArea(
              top: true,
              bottom: true,
              child: child ?? const SizedBox.shrink(),
            );
          },
          ),

      );
  }
}