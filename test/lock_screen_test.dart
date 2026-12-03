import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:journi/providers/shared_prefs_provider.dart';
import 'package:journi/screens/lock_screen.dart';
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
}
