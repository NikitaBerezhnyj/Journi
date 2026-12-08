import 'package:flutter_test/flutter_test.dart';
import 'package:journi/features/streak/domain/streak_day.dart';
import 'package:journi/features/streak/domain/streak_state.dart';
import 'package:journi/core/utils/date_utils.dart';
import 'package:journi/features/streak/domain/streak_utils.dart';

final today = DateTime(2026, 12, 3);
DateTime daysAgo(int n) => DateTime(today.year, today.month, today.day - n);

/// [pattern] is read from today backwards: w = written, f = frozen, - = empty.
int streakOf(String pattern) => stateOf(pattern).streakCount;

StreakState stateOf(String pattern) {
  final diary = <String, StreakDay>{};
  final frozen = <String>{};
  for (var i = 0; i < pattern.length; i++) {
    final date = daysAgo(i);
    if (pattern[i] == 'w') {
      diary[dateKey(date)] = StreakDay(date: date, hasDiary: true);
    }
    if (pattern[i] == 'f') frozen.add(dateKey(date));
  }
  return computeStreakState(
    today: today,
    diaryMap: diary,
    freezeUsedDates: frozen,
    freezesAvailable: 1,
    daysWrittenAfterFreeze: 2,
  );
}

void main() {
  test('no entries means no streak', () {
    expect(streakOf(''), 0);
  });

  test('counts consecutive written days including today', () {
    expect(streakOf('www-w'), 3);
  });

  test('an unwritten today does not break the streak yet', () {
    expect(streakOf('-ww'), 2);
  });

  test('a missed day before today breaks the streak', () {
    expect(streakOf('w-w'), 1);
    expect(streakOf('--ww'), 0);
  });

  test('frozen days bridge the gap but are not counted', () {
    expect(streakOf('wffw'), 2);
    expect(streakOf('-fw'), 1);
  });

  test(
    'last 7 days run oldest to today and carry written and frozen flags',
    () {
      final state = stateOf('wf-----w');
      final days = state.last7Days;
      expect(days, hasLength(7));
      expect(days.first.date, daysAgo(6));
      expect(days.last.date, today);
      expect(days.last.hasDiary, isTrue);
      expect(days[5].isFrozen, isTrue);
      expect(days.where((d) => d.hasDiary), hasLength(1));
    },
  );

  test('passes freeze counters through', () {
    final state = stateOf('w');
    expect(state.freezesAvailable, 1);
    expect(state.daysWrittenAfterFreeze, 2);
    expect(state.daysToRestoreFreeze, 3);
  });
}
