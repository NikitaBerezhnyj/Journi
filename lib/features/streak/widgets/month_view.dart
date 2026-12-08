import 'package:kolo_app/kolo_app.dart';
import 'package:flutter/material.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:journi/features/streak/domain/streak_day.dart';
import 'package:journi/core/utils/date_utils.dart';
import 'package:journi/features/streak/widgets/day_view.dart';

class MonthView extends StatelessWidget {
  final DateTime month;
  final DateTime today;
  final Map<String, StreakDay> daysMap;
  final Function(DateTime) onDayTap;

  const MonthView({
    super.key,
    required this.month,
    required this.today,
    required this.daysMap,
    required this.onDayTap,
  });

  List<DateTime?> _buildCalendarDays(DateTime month, int firstDayOfWeek) {
    final first = DateTime(month.year, month.month, 1);
    final daysInMonth = DateUtils.getDaysInMonth(month.year, month.month);
    final offset = (first.weekday % 7 - firstDayOfWeek + 7) % 7;
    return [
      ...List.filled(offset, null),
      ...List.generate(
        daysInMonth,
        (i) => DateTime(month.year, month.month, i + 1),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    // 0 = Sunday, matching MaterialLocalizations; 7 Jan 2024 was a Sunday.
    final firstDayOfWeek = MaterialLocalizations.of(
      context,
    ).firstDayOfWeekIndex;
    final days = _buildCalendarDays(month, firstDayOfWeek);

    final weekDays = List.generate(7, (index) {
      final date = DateTime(2024, 1, 7 + firstDayOfWeek + index);
      return getWeekday(date, t);
    });

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        KoloSpace.md,
        KoloSpace.md,
        KoloSpace.md,
        KoloSpace.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12, top: KoloSpace.xs),
            child: Text(
              formatMonth(month, t),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: cs.onSurface,
              ),
            ),
          ),
          Row(
            children: weekDays.map((label) {
              return Expanded(
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      maxLines: 1,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: KoloSpace.sm),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisExtent: 52,
            ),
            itemCount: days.length,
            itemBuilder: (context, index) {
              final date = days[index];
              if (date == null) return const SizedBox();
              final key = date.toIso8601String().substring(0, 10);
              final entry = daysMap[key];
              return DayView(
                date: date,
                today: today,
                hasDiary: entry?.hasDiary ?? false,
                isFrozen: entry?.isFrozen ?? false,
                mode: DayViewMode.calendar,
                onPress: () => onDayTap(date),
              );
            },
          ),
        ],
      ),
    );
  }
}
