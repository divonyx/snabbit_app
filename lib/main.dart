import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app/routes/app_pages.dart';
import 'app/translations/app_translations.dart';
import 'reusability/theme/app_colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
      systemNavigationBarDividerColor: Colors.transparent,
    ),
  );
  await GetStorage.init();

  // Handle layout overflow exceptions gracefully so they don't break app flow
  FlutterError.onError = (FlutterErrorDetails details) {
    final bool isOverflow = details.exceptionAsString().contains(
      'A RenderFlex overflowed',
    );
    if (isOverflow) {
      debugPrint('Suppressed layout overflow: ${details.exceptionAsString()}');
      return;
    }
    FlutterError.presentError(details);
  };

  runApp(const SnabbitApp());
}

class SnabbitApp extends StatelessWidget {
  const SnabbitApp({super.key});

  Locale _savedLocale() {
    final box = GetStorage();
    final code = box.read<String>('selected_language_code') ?? 'en';
    const localeMap = {'en': 'en_US', 'gu': 'gu_IN'};
    final localeStr = localeMap[code] ?? 'en_US';
    final parts = localeStr.split('_');
    return Locale(parts[0], parts.length > 1 ? parts[1] : '');
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Snabbit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.appPrimaryColor,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          scrolledUnderElevation: 0,
          centerTitle: true,
          backgroundColor: AppColors.white,
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
            systemNavigationBarColor: Colors.white,
            systemNavigationBarIconBrightness: Brightness.dark,
            systemNavigationBarDividerColor: Colors.transparent,
          ),
        ),
      ),
      translations: AppTranslations(),
      locale: _savedLocale(),
      fallbackLocale: const Locale('en', 'US'),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        physics: const BouncingScrollPhysics(),
        overscroll: false,
      ),
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        final screenWidth = mediaQuery.size.width;
        final isTablet = screenWidth >= 600;

        // Adaptive responsive scaling: clamps text scaling so accessibility settings
        // don't break layout on small devices while maintaining readability
        Widget responsiveApp = MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: mediaQuery.textScaler.clamp(
              minScaleFactor: 0.85,
              maxScaleFactor: 1.10,
            ),
          ),
          child: child ?? const SizedBox.shrink(),
        );

        // On tablet / iPad / foldable displays, frame the mobile viewport centered
        // so that the UI never stretches awkwardly across wide screens
        if (isTablet) {
          return Container(
            color: const Color(0xFF0F172A),
            alignment: Alignment.center,
            child: ClipRect(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: responsiveApp,
              ),
            ),
          );
        }

        return responsiveApp;
      },
    );
  }
}
