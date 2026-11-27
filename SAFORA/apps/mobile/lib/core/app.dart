/// SAFORA Main Application Widget
///
/// Sets up theme, localization, routing, and global providers.

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../config/app_config.dart';
import '../routing/app_router.dart';
import '../shared/theme/app_theme.dart';

/// Main SAFORA application widget
class SaforaApp extends StatelessWidget {
  /// Current theme mode (can be updated via provider)
  final AppThemeMode themeMode;

  /// Current locale (can be updated via provider)
  final Locale locale;

  const SaforaApp({
    super.key,
    this.themeMode = AppThemeMode.system,
    this.locale = const Locale('en'),
  });

  @override
  Widget build(BuildContext context) {
    // Determine brightness based on theme mode
    final brightness = _getBrightness(context);

    return MaterialApp.router(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: AppConfig.showDebugBanner,
      theme: SaforaTheme.lightTheme,
      darkTheme: SaforaTheme.darkTheme,
      themeMode: _getThemeMode(brightness),
      locale: locale,
      supportedLocales: AppConfig.supportedLanguages.map((code) => Locale(code)).toList(),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: appRouter,
      builder: (context, child) {
        // Wrap with MediaQuery to ensure text scaling respects accessibility
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(
              MediaQuery.of(context).textScaler.scale(1.0).clamp(0.8, 1.5),
            ),
          ),
          child: child!,
        );
      },
    );
  }

  Brightness _getBrightness(BuildContext context) {
    switch (themeMode) {
      case AppThemeMode.light:
        return Brightness.light;
      case AppThemeMode.dark:
        return Brightness.dark;
      case AppThemeMode.system:
        return MediaQuery.of(context).platformBrightness;
    }
  }

  ThemeMode _getThemeMode(Brightness brightness) {
    switch (themeMode) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.system:
        return ThemeMode.system;
    }
  }
}

/// SaforaApp with providers (for future state management)
class SaforaAppWithProviders extends StatelessWidget {
  const SaforaAppWithProviders({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Add providers (Riverpod, Provider, Bloc, etc.) when state management is chosen
    // For now, return the basic app
    return const SaforaApp();
  }
}