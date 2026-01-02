import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/global_imports.dart';
import 'core/network/connectivity_monitor.dart';
import 'core/resources/routes_manager.dart';
import 'core/theme/theme_controller.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'providers.dart';

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileNotifierProvider);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ConnectivityService.instance.startMonitoring();
    });

    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value:
            state.themeMode == ThemeMode.light
                ? const SystemUiOverlayStyle(
                  statusBarColor: Colors.white, // خلفية الستاتس بار
                  statusBarIconBrightness:
                      Brightness.dark, // أيقونات بيضاء للثيم الغامق
                  statusBarBrightness: Brightness.dark, // للـ iOS
                )
                : const SystemUiOverlayStyle(
                  statusBarColor: Colors.black, // خلفية الستاتس بار
                  statusBarIconBrightness: Brightness.light, // أيقونات سوداء
                  statusBarBrightness: Brightness.light, // للـ iOS
                ),
        child: MaterialApp.router(
          routerConfig: RoutesManager.router,
          debugShowCheckedModeBanner: false,
          title: 'Hotelia',
          themeMode: state.themeMode,
          darkTheme: AppTheme.darkTheme,
          theme: AppTheme.lightTheme,
          supportedLocales: const [Locale('en', ''), Locale('ar', '')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          useInheritedMediaQuery: true,
          localeResolutionCallback: (locale, supportedLocales) {
            for (var supportedLocale in supportedLocales) {
              if (supportedLocale.languageCode == locale?.languageCode) {
                return supportedLocale;
              }
            }
            return supportedLocales.first;
          },
          locale: state.locale,
          builder: EasyLoading.init(),
        ),
      ),
    );
  }
}
