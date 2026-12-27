import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/rendering.dart' show RendererBinding;

import 'theme/brand.dart';
import 'pages/landing_page.dart';
import 'i18n/locale_scope.dart';
import 'utils/prefetch.dart';
import 'utils/site_routing.dart';

Future<void> _prewarmCriticalImages() async {
  // Use your real asset paths
  const logo = AssetImage('assets/images/logo-tr.png');
  const about = AssetImage('assets/images/image-00.jpg');
  await Future.wait([
    prefetchImageNoContext(logo),
    prefetchImageNoContext(about),
  ]);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Hold first paint
  RendererBinding.instance.deferFirstFrame();

  await _prewarmCriticalImages(); // your prefetch (and font preload if any)

  // Release first paint
  RendererBinding.instance.allowFirstFrame();

  // Boot with default 'he' (URL ?lang= and saved prefs will override on web / after first run)
  final controller = LocaleController('he');
  runApp(LocaleScope(notifier: controller, child: const DarAlFajrApp()));
}

class DarAlFajrApp extends StatelessWidget {
  const DarAlFajrApp({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LocaleScope.of(context);
    final localeCode = controller.value; // 'en' | 'ar' | 'he'

    // Pick the bundled family per locale (from pubspec.yaml fonts:)
    final family = switch (localeCode) {
      'ar' => 'Cairo',
      'he' => 'Heebo',
      _ => 'Inter',
    };

    final baseTextTheme = ThemeData.light().textTheme.apply(
          fontFamily: family,
          bodyColor: Brand.text,
          displayColor: Brand.green,
        );

    // Start from a fresh ThemeData with fontFamily set in the constructor
    final base = ThemeData(
      useMaterial3: true,
      fontFamily: family,
      scaffoldBackgroundColor: Brand.bg,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: Brand.green,
        onPrimary: Colors.white,
        secondary: Brand.yellow,
        onSecondary: Brand.green,
        surface: Brand.card,
        onSurface: Brand.text,
        error: Colors.red,
        onError: Colors.white,
      ),
      textTheme: baseTextTheme.copyWith(
        headlineMedium: baseTextTheme.headlineMedium?.copyWith(
          color: Brand.green,
          fontWeight: FontWeight.w800,
        ),
        headlineSmall: baseTextTheme.headlineSmall?.copyWith(
          color: Brand.green,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: baseTextTheme.titleLarge?.copyWith(
          color: Brand.green,
          fontWeight: FontWeight.w700,
        ),
        bodyLarge: baseTextTheme.bodyLarge?.copyWith(
          color: Brand.text,
          height: 1.6,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          color: Brand.text,
          height: 1.5,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Brand.nav,
        foregroundColor: Brand.green,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: Brand.green),
        titleTextStyle: TextStyle(
          color: Brand.green,
          fontWeight: FontWeight.w700,
          fontSize: 18,
        ),
        shape: Border(bottom: BorderSide(color: Brand.outline, width: 1)),
      ),
      cardTheme: const CardThemeData(
        color: Brand.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
          side: BorderSide(color: Brand.outline),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: Brand.outline,
        thickness: 1,
        space: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: Brand.yellow,
          foregroundColor: Brand.green,
          textStyle: const TextStyle(fontWeight: FontWeight.w800),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: Brand.green,
          side: const BorderSide(color: Brand.green),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dar al-Fajr',
      locale: Locale(localeCode),
      supportedLocales: const [Locale('en'), Locale('ar'), Locale('he')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: base,
      onGenerateInitialRoutes: (_) => [
        MaterialPageRoute<void>(builder: (_) => const _AppEntry()),
      ],
      onGenerateRoute: (_) => MaterialPageRoute<void>(
        builder: (_) => const _AppEntry(),
      ),
    );
  }
}

class _AppEntry extends StatelessWidget {
  const _AppEntry();

  @override
  Widget build(BuildContext context) {
    final controller = LocaleScope.of(context);
    if (!controller.isLoaded) return const SizedBox.shrink();
    return LandingPage(initialSection: initialSectionFromWeb());
  }
}
