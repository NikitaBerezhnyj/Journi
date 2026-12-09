import 'package:flutter_test/flutter_test.dart';
import 'package:journi/features/streak/domain/streak_day.dart';
import 'package:journi/features/streak/domain/week_plan.dart';

// A Thursday.
final today = DateTime(2026, 12, 3);
const sunday = 0, monday = 1;

/// [pattern] covers the last 7 days, oldest first: w = written,
/// f = frozen, - = empty.
List<StreakDay> plan(String pattern, {int firstDay = sunday}) => planWeek(
  today: today,
  last7Days: [
    for (var i = 0; i < pattern.length; i++)
      StreakDay(
        date: DateTime(today.year, today.month, today.day - 6 + i),
        hasDiary: pattern[i] == 'w',
        isFrozen: pattern[i] == 'f',
      ),
  ],
  firstDayOfWeek: firstDay,
);

void main() {
  test('no streak puts today first with the week ahead', () {
    final days = plan('wwwww--');
    expect(days.first.date, today);
    expect(days.last.date, DateTime(2026, 12, 9));
    expect(days.every((d) => !d.hasDiary), isTrue);
  });

  test('a young streak starts the row on its first day', () {
    final days = plan('----ww-');
    expect(days.first.date, DateTime(2026, 12, 1));
    expect(days[2].date, today);
  });

  test('frozen days keep the run together', () {
    final days = plan('---wfw-');
    expect(days.first.date, DateTime(2026, 11, 30));
    expect(days[1].isFrozen, isTrue);
  });

  test('a long streak shows the calendar week', () {
    expect(plan('wwwwww-').first.date, DateTime(2026, 11, 29));
    expect(plan('wwwwwww').first.date, DateTime(2026, 11, 29));
  });

  test('the calendar week follows the locale first day', () {
    expect(
      plan('wwwwww-', firstDay: monday).first.date,
      DateTime(2026, 11, 30),
    );
  });

  test('empty history is a fresh start', () {
    expect(plan('').first.date, today);
  });
}
