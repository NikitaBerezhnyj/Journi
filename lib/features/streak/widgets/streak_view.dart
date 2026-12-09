import 'package:kolo_app/kolo_app.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:journi/app/ice_colors.dart';
import 'package:journi/features/streak/domain/streak_day.dart';
import 'package:journi/features/streak/domain/week_plan.dart';
import 'package:journi/features/streak/domain/streak_state.dart';
import 'package:journi/features/streak/widgets/day_view.dart';

class StreakView extends StatefulWidget {
  final StreakState streakState;
  final DateTime today;
  final VoidCallback onFreezeTap;
  final Function(DateTime) onDayTap;

  const StreakView({
    super.key,
    required this.streakState,
    required this.today,
    required this.onFreezeTap,
    required this.onDayTap,
  });

  @override
  State<StreakView> createState() => _StreakViewState();
}

class _StreakViewState extends State<StreakView>
    with SingleTickerProviderStateMixin {
  bool _todayLanded = false;

  // The count and status wait for today's check to touch down, then the
  // count rolls up to its new value.
  StreakState? _held;
  int? _rollFrom;
  Timer? _contact;
  late final AnimationController _roll = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
  );

  bool _todayWritten(StreakState s) =>
      s.last7Days.isNotEmpty && s.last7Days.last.hasDiary;

  @override
  void didUpdateWidget(StreakView old) {
    super.didUpdateWidget(old);
    if (!_todayWritten(old.streakState) && _todayWritten(widget.streakState)) {
      _todayLanded = true;
      if (!MediaQuery.disableAnimationsOf(context)) {
        _held = old.streakState;
        _contact?.cancel();
        _contact = Timer(landingContact, _touchDown);
      }
    }
  }

  void _touchDown() {
    final from = _held!.streakCount;
    setState(() => _held = null);
    if (from == widget.streakState.streakCount) return;
    _rollFrom = from;
    _roll.forward(from: 0);
  }

  @override
  void dispose() {
    _contact?.cancel();
    _roll.dispose();
    super.dispose();
  }

  Widget _count(ThemeData theme, int count) => Text(
    '$count',
    style: theme.textTheme.displayLarge?.copyWith(
      color: theme.colorScheme.primary,
    ),
  );

  Widget _rollingCount(ThemeData theme, int count) => ClipRect(
    child: AnimatedBuilder(
      animation: _roll,
      builder: (context, _) {
        final from = _rollFrom;
        if (from == null || !_roll.isAnimating) return _count(theme, count);
        final t = Curves.easeOutCubic.transform(_roll.value);
        return Stack(
          alignment: Alignment.center,
          children: [
            FractionalTranslation(
              translation: Offset(0, -t),
              child: Opacity(opacity: 1 - t, child: _count(theme, from)),
            ),
            FractionalTranslation(
              translation: Offset(0, 1 - t),
              child: Opacity(opacity: t, child: _count(theme, count)),
            ),
          ],
        );
      },
    ),
  );

  String _status(AppLocalizations t, StreakState s) {
    if (_todayWritten(s)) return t.statusDone;
    return s.streakCount == 0 ? t.statusStart : t.statusKeep;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final state = widget.streakState;
    final shown = _held ?? state;
    final week = planWeek(
      today: widget.today,
      last7Days: state.last7Days,
      firstDayOfWeek: MaterialLocalizations.of(context).firstDayOfWeekIndex,
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        KoloSpace.md,
        KoloSpace.sm,
        KoloSpace.md,
        KoloSpace.sm,
      ),
      child: Column(
        children: [
          MergeSemantics(
            child: Column(
              children: [
                // Already the largest text on screen; full 2x scaling would
                // push the chart below the fold on small phones.
                MediaQuery.withClampedTextScaling(
                  maxScaleFactor: 1.3,
                  child: _rollingCount(theme, shown.streakCount),
                ),
                const SizedBox(height: KoloSpace.xs),
                Text(
                  t.days_in_row(shown.streakCount),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: cs.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: KoloSpace.xs),
          AnimatedSwitcher(
            duration: koloDuration(context, const Duration(milliseconds: 200)),
            child: Text(
              _status(t, shown),
              key: ValueKey(_status(t, shown)),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(height: KoloSpace.lg),
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                KoloSpace.sm,
                KoloSpace.md,
                KoloSpace.sm,
                KoloSpace.xs,
              ),
              child: Column(
                children: [
                  _WeekRow(
                    days: week,
                    today: widget.today,
                    animateLanding: _todayLanded,
                    onDayTap: widget.onDayTap,
                  ),
                  const Divider(
                    height: KoloSpace.lg,
                    indent: 12,
                    endIndent: 12,
                  ),
                  _FreezeRow(
                    freezesAvailable: state.freezesAvailable,
                    onTap: widget.onFreezeTap,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Consecutive covered days are joined by a band so the run reads as one line.
class _WeekRow extends StatelessWidget {
  final List<StreakDay> days;
  final DateTime today;
  final bool animateLanding;
  final Function(DateTime) onDayTap;

  const _WeekRow({
    required this.days,
    required this.today,
    required this.animateLanding,
    required this.onDayTap,
  });

  bool _covered(int i) =>
      i >= 0 && i < days.length && (days[i].hasDiary || days[i].isFrozen);

  @override
  Widget build(BuildContext context) {
    final band = Theme.of(context).colorScheme.secondaryContainer;
    Widget half(bool on) =>
        Expanded(child: on ? ColoredBox(color: band) : const SizedBox());

    return Row(
      children: [
        for (var i = 0; i < days.length; i++)
          Expanded(
            child: Stack(
              children: [
                Positioned(
                  top: 6,
                  height: 32,
                  left: 0,
                  right: 0,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      half(_covered(i) && _covered(i - 1)),
                      half(_covered(i) && _covered(i + 1)),
                    ],
                  ),
                ),
                DayView(
                  date: days[i].date,
                  today: today,
                  hasDiary: days[i].hasDiary,
                  isFrozen: days[i].isFrozen,
                  mode: DayViewMode.streak,
                  animateLanding: animateLanding,
                  onPress: () => onDayTap(days[i].date),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _FreezeRow extends StatelessWidget {
  final int freezesAvailable;
  final VoidCallback onTap;

  const _FreezeRow({required this.freezesAvailable, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final label = AppLocalizations.of(
      context,
    )!.freezeIndicatorLabel(freezesAvailable);

    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: KoloRadius.container,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: kMinInteractiveDimension,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: KoloSpace.md,
              vertical: KoloSpace.sm,
            ),
            child: Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: KoloSpace.sm,
              runSpacing: KoloSpace.xs,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < 2; i++)
                      Icon(
                        Icons.ac_unit_rounded,
                        size: 22,
                        color: i < freezesAvailable
                            ? context.ice.ink
                            : cs.outlineVariant,
                      ),
                  ],
                ),
                // The chevron rides on the label's last line, so a wrapped
                // label at large text sizes never leaves it on its own line.
                Text.rich(
                  TextSpan(
                    text: label,
                    children: [
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: Icon(
                          Icons.chevron_right_rounded,
                          size: 20,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
