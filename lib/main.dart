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

  /// Restore persisted locale from GetStorage.
  Locale _savedLocale() {
    final box = GetStorage();
    final code = box.read<String>('selected_language_code') ?? 'en';
    const localeMap = {
      'en': 'en_US',
      'hi': 'hi_IN',
      'gu': 'gu_IN',
      'mr': 'mr_IN',
      'bn': 'bn_IN',
      'ta': 'ta_IN',
      'te': 'te_IN',
      'kn': 'kn_IN',
      'ml': 'ml_IN',
      'pa': 'pa_IN',
      'ur': 'ur_PK',
    };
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
        ),
      ),
      translations: AppTranslations(),
      locale: _savedLocale(),
      fallbackLocale: const Locale('en', 'US'),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: mediaQuery.textScaler.clamp(
              minScaleFactor: 0.85,
              maxScaleFactor: 1.0,
            ),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
