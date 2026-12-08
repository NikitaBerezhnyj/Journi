import 'package:journi/features/streak/domain/streak_day.dart';

/// Picks the seven days the home row shows.
///
/// A young streak is laid out from its first day, so the empty circles ahead
/// are the run still to fill. A streak with at least six covered days before
/// today switches to the calendar week.
List<StreakDay> planWeek({
  required DateTime today,
  required List<StreakDay> last7Days,
  required int firstDayOfWeek,
}) {
  DateTime dayOffset(int n) => DateTime(today.year, today.month, today.day + n);
  bool same(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
  StreakDay dayAt(DateTime date) => last7Days.firstWhere(
    (d) => same(d.date, date),
    orElse: () => StreakDay(date: date, hasDiary: false),
  );
  bool covered(StreakDay d) => d.hasDiary || d.isFrozen;

  var before = 0;
  while (before < 6 && covered(dayAt(dayOffset(-before - 1)))) {
    before++;
  }
  final start = before < 6
      ? -before
      : -((today.weekday % 7 - firstDayOfWeek + 7) % 7);
  return [for (var i = 0; i < 7; i++) dayAt(dayOffset(start + i))];
}
