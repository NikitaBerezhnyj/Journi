import 'package:journi/features/streak/domain/streak_day.dart';

class StreakState {
  final int streakCount;
  final int freezesAvailable;
  final int daysWrittenAfterFreeze;
  final int daysToRestoreFreeze;
  final List<StreakDay> last7Days;

  StreakState({
    required this.streakCount,
    required this.freezesAvailable,
    required this.daysWrittenAfterFreeze,
    required this.daysToRestoreFreeze,
    required this.last7Days,
  });

  int get daysUntilRestore =>
      freezesAvailable >= 2 ? 0 : daysToRestoreFreeze - daysWrittenAfterFreeze;
}
