import 'package:dar_al_fajr/content/site_content.dart';
import 'package:dar_al_fajr/sections/home_section.dart';
import 'package:dar_al_fajr/utils/site_routing.dart';
import 'package:dar_al_fajr/widgets/site_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

SiteNavKeys _makeNavKeys() => SiteNavKeys(
      home: GlobalKey(),
      about: GlobalKey(),
      donate: GlobalKey(),
      photos: GlobalKey(),
      contact: GlobalKey(),
    );

void main() {
  group('parseInitialSectionFromUri', () {
    test('maps support and donate routes to SiteSectionId.donate', () {
      const donateUris = [
        'https://daralfajr.org/support',
        'https://daralfajr.org/support/',
        'https://daralfajr.org/he/support',
        'https://daralfajr.org/ar/support',
        'https://daralfajr.org/en/support',
        'https://daralfajr.org/donate',
        'https://daralfajr.org/he/donate',
        'https://daralfajr.org/#support',
        'https://daralfajr.org/#donate',
      ];

      for (final raw in donateUris) {
        expect(
          parseInitialSectionFromUri(Uri.parse(raw)),
          SiteSectionId.donate,
          reason: 'Expected $raw to map to donate section',
        );
      }
    });

    test('returns null for root, locale-only, and unknown routes', () {
      const otherUris = [
        'https://daralfajr.org/',
        'https://daralfajr.org/he',
        'https://daralfajr.org/ar',
        'https://daralfajr.org/en',
        'https://daralfajr.org/unknown',
        'https://daralfajr.org/he/unknown',
      ];

      for (final raw in otherUris) {
        expect(
          parseInitialSectionFromUri(Uri.parse(raw)),
          isNull,
          reason: 'Expected $raw to return null',
        );
      }
    });
  });

  group('Fajr Competition button', () {
    for (final locale in ['he', 'ar', 'en']) {
      testWidgets('HomeSection renders and triggers CTA for $locale', (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        var tapped = false;
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: HomeSection(
                  locale: locale,
                  onDonateTap: () {},
                  onAboutTap: () {},
                  onCompetitionTap: () => tapped = true,
                ),
              ),
            ),
          ),
        );

        final title = t(CompetitionContent.title, locale);
        final subtitle = t(CompetitionContent.subtitle, locale);
        final badge = t(CompetitionContent.badge, locale);
        final finder = find.text(title);
        expect(finder, findsOneWidget);
        expect(find.text(subtitle), findsOneWidget);
        expect(find.text(badge), findsOneWidget);

        await tester.tap(finder);
        await tester.pump();
        expect(tapped, isTrue);
      });
    }

    testWidgets('SiteAppBar desktop renders and triggers button', (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            appBar: SiteAppBar(
              locale: 'en',
              keys: _makeNavKeys(),
              onNavigate: (_) {},
              onLocaleChanged: (_) {},
              onCompetitionTap: () => tapped = true,
            ),
          ),
        ),
      );

      final label = t(NavContent.fajrCompetitionShort, 'en');
      final finder = find.text(label);
      expect(finder, findsOneWidget);

      await tester.tap(finder);
      await tester.pump();
      expect(tapped, isTrue);
    });

    testWidgets('SiteAppBar mobile bar always renders Fajr 40 button', (tester) async {
      tester.view.physicalSize = const Size(430, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            appBar: SiteAppBar(
              locale: 'en',
              keys: _makeNavKeys(),
              onNavigate: (_) {},
              onLocaleChanged: (_) {},
              onCompetitionTap: () => tapped = true,
            ),
          ),
        ),
      );

      final label = t(NavContent.fajrCompetitionShort, 'en');
      final finder = find.text(label);
      expect(finder, findsOneWidget);

      await tester.tap(finder);
      await tester.pump();
      expect(tapped, isTrue);
    });

    testWidgets('SiteAppBar mobile menu renders and triggers button', (tester) async {
      tester.view.physicalSize = const Size(430, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            appBar: SiteAppBar(
              locale: 'en',
              keys: _makeNavKeys(),
              onNavigate: (_) {},
              onLocaleChanged: (_) {},
              onCompetitionTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byTooltip('Menu'));
      await tester.pumpAndSettle();

      final title = t(CompetitionContent.title, 'en');
      final subtitle = t(CompetitionContent.subtitle, 'en');
      final finder = find.text(title);
      expect(finder, findsOneWidget);
      expect(find.text(subtitle), findsOneWidget);

      await tester.tap(finder);
      await tester.pumpAndSettle();
      expect(tapped, isTrue);
    });
  });
}
