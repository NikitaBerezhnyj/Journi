import 'package:kolo_app/kolo_app.dart';
import 'package:flutter/material.dart';

import 'package:journi/features/streak/domain/streak_day.dart';
import 'package:journi/features/streak/widgets/month_view.dart';

class CalendarView extends StatelessWidget {
  final Map<String, StreakDay> days;
  final DateTime today;
  final Function(DateTime) onDayTap;
  final Widget header;

  const CalendarView({
    super.key,
    required this.days,
    required this.today,
    required this.onDayTap,
    required this.header,
  });

  @override
  Widget build(BuildContext context) {
    final dates = days.keys.map((k) => DateTime.parse(k)).toList()..sort();
    final start = dates.isNotEmpty
        ? DateTime(dates.first.year, dates.first.month)
        : DateTime(DateTime.now().year, DateTime.now().month);
    final end = DateTime.now();

    final months = _generateMonths(start, end);

    return LayoutBuilder(
      builder: (context, box) {
        final gutter = koloGutter(box.maxWidth);
        return ListView.builder(
          padding: EdgeInsets.fromLTRB(gutter, 0, gutter, KoloSpace.lg),
          itemCount: months.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) return header;
            return MonthView(
              month: months[index - 1],
              today: today,
              daysMap: days,
              onDayTap: onDayTap,
            );
          },
        );
      },
    );
  }

  List<DateTime> _generateMonths(DateTime start, DateTime end) {
    final months = <DateTime>[];

    DateTime current = DateTime(end.year, end.month);

    while (!current.isBefore(start)) {
      months.add(current);
      current = DateTime(current.year, current.month - 1);
    }

    return months;
  }
}
