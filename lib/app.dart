
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zoonify/routes/router.dart';
import 'package:zoonify/utils/app_colors.dart';
import 'package:zoonify/utils/app_styles.dart';

class ZoonifyApp extends ConsumerWidget {
  const ZoonifyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Zoonify',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.violet600,
        scaffoldBackgroundColor: AppColors.gray50,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.violet600,
          primary: AppColors.violet600,
          secondary: AppColors.blue50,
          background: AppColors.gray50,
          surface: AppColors.white,
          onPrimary: AppColors.white,
          onSecondary: AppColors.gray900,
          onBackground: AppColors.gray900,
          onSurface: AppColors.gray900,
          error: AppColors.red600,
        ),
        textTheme: const TextTheme(
          displayLarge: AppStyles.display,
          displayMedium: AppStyles.h1,
          displaySmall: AppStyles.h2,
          headlineMedium: AppStyles.h3,
          headlineSmall: AppStyles.h4,
          titleLarge: AppStyles.h5,
          bodyLarge: AppStyles.bodyLg,
          bodyMedium: AppStyles.body,
          bodySmall: AppStyles.bodySm,        
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppStyles.radiusLg),
            side: const BorderSide(color: AppColors.gray200),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.white,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: AppStyles.h5,
          iconTheme: IconThemeData(color: AppColors.gray900),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.violet600,
            foregroundColor: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppStyles.radiusMd),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppStyles.spacingLg,
              vertical: AppStyles.spacingMd,
            ),
            textStyle: AppStyles.body.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.violet600,
            side: const BorderSide(color: AppColors.violet200),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppStyles.radiusMd),
            ),
             padding: const EdgeInsets.symmetric(
              horizontal: AppStyles.spacingLg,
              vertical: AppStyles.spacingMd,
            ),
            textStyle: AppStyles.body.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.violet600,
             padding: const EdgeInsets.symmetric(
              horizontal: AppStyles.spacingLg,
              vertical: AppStyles.spacingMd,
            ),
            textStyle: AppStyles.body.copyWith(fontWeight: FontWeight.w600),
          ), 
        ),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}
