import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:journi/main.dart';
import 'package:journi/features/streak/widgets/ice_colors.dart';
import 'package:kolo_app/kolo_app.dart';
import 'package:journi/features/streak/domain/streak_day.dart';
import 'package:journi/features/streak/domain/streak_state.dart';
import 'package:journi/features/streak/widgets/day_view.dart';
import 'package:journi/features/streak/widgets/streak_view.dart';

void main() {
  final today = DateTime(2026, 12, 3);

  StreakState streak({required bool writtenToday}) => StreakState(
    streakCount: writtenToday ? 4 : 3,
    freezesAvailable: 2,
    daysWrittenAfterFreeze: 0,
    daysToRestoreFreeze: 3,
    last7Days: [
      for (var i = 6; i >= 0; i--)
        StreakDay(
          date: today.subtract(Duration(days: i)),
          hasDiary: i > 0 ? i <= 3 : writtenToday,
        ),
    ],
  );

  Future<void> pump(
    WidgetTester tester,
    StreakState state, {
    bool reduceMotion = false,
  }) => tester.pumpWidget(
    MaterialApp(
      theme: koloTheme(
        seed: JourniApp.seed,
        brightness: Brightness.light,
        extensions: [IceColors.of(Brightness.light)],
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
        child: child!,
      ),
      home: Scaffold(
        body: StreakView(
          streakState: state,
          today: today,
          onFreezeTap: () {},
          onDayTap: (_) {},
        ),
      ),
    ),
  );

  testWidgets('the count waits for today\'s check to land, then rolls up', (
    tester,
  ) async {
    await pump(tester, streak(writtenToday: false));
    await pump(tester, streak(writtenToday: true));

    await tester.pump(landingContact - const Duration(milliseconds: 20));
    expect(find.text('3'), findsOneWidget);
    expect(find.text('4'), findsNothing);

    await tester.pumpAndSettle();
    expect(find.text('3'), findsNothing);
    expect(find.text('4'), findsOneWidget);
  });

  testWidgets('with animations disabled the count changes at once', (
    tester,
  ) async {
    await pump(tester, streak(writtenToday: false), reduceMotion: true);
    await pump(tester, streak(writtenToday: true), reduceMotion: true);
    await tester.pump();
    expect(find.text('4'), findsOneWidget);
    expect(find.text('3'), findsNothing);
  });
}
