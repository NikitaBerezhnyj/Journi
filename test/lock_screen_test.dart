import 'package:kolo_app/kolo_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:journi/app/app.dart';
import 'package:journi/features/lock/screens/lock_screen.dart';
import 'package:journi/features/lock/screens/pin_setup_screen.dart';
import 'package:journi/features/lock/widgets/pin_pad.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Back does not pop the route hidden under the lock', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final navigator = GlobalKey<NavigatorState>();
    final locked = ValueNotifier(false);
    ModalRoute<Object?>? entryRoute;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
        child: MaterialApp(
          navigatorKey: navigator,
          theme: koloTheme(seed: JourniApp.seed, brightness: Brightness.light),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => ValueListenableBuilder(
            valueListenable: locked,
            builder: (context, isLocked, _) => Stack(
              children: [
                Offstage(offstage: isLocked, child: child),
                if (isLocked) LockScreen(coveredRoute: entryRoute),
              ],
            ),
          ),
          home: const Text('home'),
        ),
      ),
    );
    navigator.currentState!.push(
      MaterialPageRoute<void>(
        builder: (context) {
          entryRoute = ModalRoute.of(context);
          return const Text('entry');
        },
      ),
    );
    await tester.pumpAndSettle();

    locked.value = true;
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('entry', skipOffstage: false), findsOneWidget);

    locked.value = false;
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('entry', skipOffstage: false), findsNothing);
  });

  testWidgets('every rejected PIN is announced, not just the first', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: koloTheme(seed: JourniApp.seed, brightness: Brightness.light),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => PinPad(
              title: 'Enter your PIN',
              message: 'Wrong PIN',
              messageIsError: true,
              onComplete: (_) => setState(() {}),
            ),
          ),
        ),
      ),
    );

    for (var attempt = 0; attempt < 2; attempt++) {
      for (var i = 0; i < pinLength; i++) {
        await tester.tap(find.text('1'));
      }
      await tester.pumpAndSettle();
    }
    expect(tester.takeAnnouncements().map((a) => a.message), [
      'Wrong PIN',
      'Wrong PIN',
    ]);
  });

  testWidgets('PIN setup announces the step that asks for the PIN again', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: koloTheme(seed: JourniApp.seed, brightness: Brightness.light),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const PinSetupScreen(),
      ),
    );
    final t = AppLocalizations.of(tester.element(find.byType(PinSetupScreen)))!;

    for (var i = 0; i < pinLength; i++) {
      await tester.tap(find.text('1'));
    }
    await tester.pumpAndSettle();
    expect(tester.takeAnnouncements().map((a) => a.message), [t.lockRepeatPin]);
  });
}
