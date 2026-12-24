// SPDX-License-Identifier: MIT
// Copyright (c) 2024-2026 Jannis Gerardis

import 'package:disastron/app/app_locales.dart';
import 'package:disastron/app/locale_easy_bridge.dart';
import 'package:disastron/app/locale_provider.dart';
import 'package:disastron/core/preferences/prefs_keys.dart';
import 'package:disastron/features/inference/data/predefined_models_loader.dart';
import 'package:disastron/main.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ProviderContainer> _pumpAppInEnglish(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues(<String, Object>{
    PrefsKeys.languageInitialDone: true,
    PrefsKeys.termsAccepted: true,
    PrefsKeys.localeCode: 'en',
  });
  await EasyLocalization.ensureInitialized();

  final ProviderContainer container = ProviderContainer();
  addTearDown(container.dispose);

  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: AppLocales.supported,
      path: 'assets/translations',
      fallbackLocale: AppLocales.localeFromCode(AppLocales.codes.first),
      startLocale: AppLocales.localeFromCode('en'),
      child: UncontrolledProviderScope(
        container: container,
        child: const LocaleEasyBridge(child: MyApp()),
      ),
    ),
  );
  for (int i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 250));
  }
  return container;
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await PredefinedInferenceModelsLoader.ensureLoaded();
  });

  testWidgets(
    'switching language from English to Greek (el) renders without ErrorWidget or localization failures',
    (WidgetTester tester) async {
      final ProviderContainer container = await _pumpAppInEnglish(tester);

      // Baseline: English renders cleanly with no ErrorWidgets.
      expect(find.byType(ErrorWidget), findsNothing);
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.byType(NavigationBar), findsOneWidget);

      // Capture FlutterErrors thrown while switching to Greek (in release mode,
      // each build error replaces the widget subtree with a solid gray ErrorWidget).
      final List<FlutterErrorDetails> capturedErrors = <FlutterErrorDetails>[];
      final void Function(FlutterErrorDetails)? previousOnError =
          FlutterError.onError;
      FlutterError.onError = capturedErrors.add;
      try {
        await container.read(appLocaleProvider.notifier).setLocaleCode('el');
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
      } finally {
        FlutterError.onError = previousOnError;
      }

      expect(
        capturedErrors,
        isEmpty,
        reason:
            'Switching to Greek (el) should not trigger FlutterError / missing '
            'MaterialLocalizations failures, which render as gray regions in '
            'release builds. Captured:\n'
            '${capturedErrors.map((FlutterErrorDetails e) => e.exceptionAsString()).join('\n---\n')}',
      );
      expect(
        find.byType(ErrorWidget),
        findsNothing,
        reason: 'No ErrorWidget (gray box in release mode) should be rendered.',
      );

      // Core Material chrome must remain rendered and backed by MaterialLocalizations.
      final Finder navBarFinder = find.byType(NavigationBar);
      expect(navBarFinder, findsOneWidget);
      expect(find.byType(AppBar), findsOneWidget);
      expect(
        Localizations.of<MaterialLocalizations>(
          tester.element(navBarFinder),
          MaterialLocalizations,
        ),
        isNotNull,
        reason: 'material_ui MaterialLocalizations must resolve for el.',
      );

      // Visiting every bottom tab and opening the drawer works without errors.
      final Finder destinations = find.descendant(
        of: navBarFinder,
        matching: find.byType(NavigationDestination),
      );
      expect(destinations, findsNWidgets(4));
      for (int i = 0; i < 4; i++) {
        await tester.tap(destinations.at(i));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.byType(ErrorWidget), findsNothing);
      }

      tester.firstState<ScaffoldState>(find.byType(Scaffold)).openDrawer();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(Drawer), findsOneWidget);
      expect(find.byType(ErrorWidget), findsNothing);
    },
  );

  testWidgets(
    'switching to every supported non-English locale resolves MaterialLocalizations without ErrorWidget',
    (WidgetTester tester) async {
      final ProviderContainer container = await _pumpAppInEnglish(tester);

      final Iterable<String> nonEnglishCodes = AppLocales.codes.where(
        (String code) => code != 'en',
      );

      for (final String code in nonEnglishCodes) {
        final List<FlutterErrorDetails> capturedErrors =
            <FlutterErrorDetails>[];
        final void Function(FlutterErrorDetails)? previousOnError =
            FlutterError.onError;
        FlutterError.onError = capturedErrors.add;
        try {
          await container.read(appLocaleProvider.notifier).setLocaleCode(code);
          for (int i = 0; i < 4; i++) {
            await tester.pump(const Duration(milliseconds: 250));
          }
        } finally {
          FlutterError.onError = previousOnError;
        }

        expect(
          capturedErrors,
          isEmpty,
          reason:
              'Locale "$code" triggered FlutterErrors:\n'
              '${capturedErrors.map((FlutterErrorDetails e) => e.exceptionAsString()).join('\n---\n')}',
        );
        expect(find.byType(ErrorWidget), findsNothing);

        final Finder navBarFinder = find.byType(NavigationBar);
        expect(navBarFinder, findsOneWidget);
        expect(
          Localizations.of<MaterialLocalizations>(
            tester.element(navBarFinder),
            MaterialLocalizations,
          ),
          isNotNull,
          reason: 'material_ui MaterialLocalizations must resolve for $code.',
        );
      }
    },
  );
}
