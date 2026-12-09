import 'package:kolo_app/kolo_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:journi/app/ice_colors.dart';
import 'package:journi/core/utils/format.dart';
import 'package:journi/features/diary/domain/diary_utils.dart';
import 'package:journi/features/streak/widgets/day_marks.dart';

enum DayViewMode { streak, calendar }

const landingDuration = Duration(milliseconds: 520);

/// When the landing check touches the chart, 55% of the way in.
const landingContact = Duration(milliseconds: 286);

class DayView extends StatelessWidget {
  final DateTime date;
  final DateTime today;
  final bool hasDiary;
  final bool isFrozen;
  final VoidCallback onPress;
  final DayViewMode mode;
  final bool animateLanding;

  const DayView({
    super.key,
    required this.date,
    required this.today,
    required this.hasDiary,
    required this.onPress,
    this.isFrozen = false,
    this.mode = DayViewMode.calendar,
    this.animateLanding = false,
  });

  bool get _isToday => DateUtils.isSameDay(date, today);

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final onTap = canOpenDiary(date: date, today: today, hasDiary: hasDiary)
        ? onPress
        : null;

    return Semantics(
      button: onTap != null,
      label: _semanticLabel(t),
      onTap: onTap,
      excludeSemantics: true,
      child: mode == DayViewMode.streak
          ? GestureDetector(
              onTap: onTap,
              behavior: HitTestBehavior.opaque,
              child: _buildStreakDay(context, t, onTap),
            )
          : _InkOver(onTap: onTap, child: _buildCalendarDay(context)),
    );
  }

  String _semanticLabel(AppLocalizations t) => [
    DateFormat.yMMMMEEEEd(t.localeName).format(date),
    if (_isToday) t.dayToday,
    if (hasDiary) t.dayWritten else if (isFrozen) t.dayFrozen else t.dayEmpty,
  ].join(', ');

  Widget _buildStreakDay(
    BuildContext context,
    AppLocalizations t,
    VoidCallback? onTap,
  ) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final Widget mark;
    if (hasDiary) {
      mark = _isToday && animateLanding
          ? const _LandingMark()
          : const DoneMark(size: 36);
    } else if (isFrozen) {
      mark = const FrostMark(size: 36);
    } else if (_isToday) {
      mark = DaySlot(size: 36, color: cs.primary, dashed: true);
    } else {
      mark = DaySlot(size: 26, color: cs.outlineVariant);
    }
    final isFuture = date.isAfter(today);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _InkOver(
          onTap: onTap,
          child: SizedBox.square(dimension: 44, child: Center(child: mark)),
        ),
        const SizedBox(height: KoloSpace.sm),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            getWeekday(date, t),
            maxLines: 1,
            style: theme.textTheme.labelMedium?.copyWith(
              color: _isToday
                  ? cs.primary
                  : isFuture
                  ? cs.onSurface.withValues(alpha: 0.38)
                  : cs.onSurfaceVariant,
              fontWeight: _isToday ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCalendarDay(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isFuture = date.isAfter(today);

    final Color? fill;
    final Color textColor;
    if (hasDiary) {
      fill = cs.primary;
      textColor = cs.onPrimary;
    } else if (isFrozen) {
      fill = context.ice.fill;
      textColor = context.ice.deep;
    } else {
      fill = null;
      textColor = _isToday
          ? cs.primary
          : isFuture
          // Material's disabled emphasis: future days are not writable yet.
          ? cs.onSurface.withValues(alpha: 0.38)
          : cs.onSurfaceVariant;
    }

    return Center(
      child: Container(
        width: 44,
        height: 44,
        padding: EdgeInsets.all(_isToday ? 4 : 2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: _isToday ? Border.all(color: cs.primary, width: 2) : null,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(shape: BoxShape.circle, color: fill),
          child: Padding(
            padding: const EdgeInsets.all(KoloSpace.xs),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '${date.day}',
                maxLines: 1,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: textColor,
                  fontWeight: fill != null || _isToday
                      ? FontWeight.w700
                      : FontWeight.w400,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Ink on the Card below would hide under the run band and the filled discs,
// so the ripple gets its own transparent Material above the mark.
class _InkOver extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget child;

  const _InkOver({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.center,
    children: [
      child,
      Positioned.fill(
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(onTap: onTap, customBorder: const CircleBorder()),
        ),
      ),
    ],
  );
}

// Today's check pops onto the chart when it first appears.
class _LandingMark extends StatefulWidget {
  const _LandingMark();

  @override
  State<_LandingMark> createState() => _LandingMarkState();
}

class _LandingMarkState extends State<_LandingMark>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: landingDuration,
  );

  late final Animation<double> _scale = TweenSequence<double>([
    TweenSequenceItem(
      tween: Tween(
        begin: 1.7,
        end: 0.9,
      ).chain(CurveTween(curve: Curves.easeInCubic)),
      weight: 55,
    ),
    TweenSequenceItem(
      tween: Tween(
        begin: 0.9,
        end: 1.0,
      ).chain(CurveTween(curve: Curves.easeOutBack)),
      weight: 45,
    ),
  ]).animate(_controller);

  late final Animation<double> _fade = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0, 0.3),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller.isAnimating || _controller.isCompleted) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else {
      _controller.forward();
      Future.delayed(landingContact, HapticFeedback.lightImpact);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _fade,
    child: ScaleTransition(scale: _scale, child: const DoneMark(size: 36)),
  );
}
