import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:journi/features/settings/screens/settings_screen.dart';
import 'package:journi/core/analytics/analytics_service.dart';
import 'package:journi/app/app.dart';
import 'package:kolo_app/kolo_app.dart';
import 'package:journi/features/streak/widgets/streak_view.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:journi/features/diary/providers/diary_provider.dart';
import 'package:journi/features/streak/providers/freeze_provider.dart';
import 'package:journi/core/time/time_service_provider.dart';
import 'package:journi/features/streak/domain/streak_day.dart';
import 'package:journi/features/streak/domain/streak_state.dart';
import 'package:journi/features/streak/widgets/calendar_view.dart';
import 'package:journi/features/streak/widgets/freeze_info_bottom_sheet.dart';
import 'package:journi/features/diary/screens/diary_entry_screen.dart';
import 'package:journi/features/diary/screens/search_screen.dart';
import 'package:journi/features/home/providers/offer_provider.dart';
import 'package:journi/features/home/widgets/offer_card.dart';

const _sidePaneWidth = 400.0;

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  ProviderSubscription? _streakSubscription;
  ProviderSubscription? _streakAnalyticsSubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _streakSubscription = ref.listenManual(streakDaysMapProvider, (
        _,
        next,
      ) async {
        if (next is! AsyncData<Map<String, StreakDay>>) return;
        final diaryMap = next.value;
        final today = ref.read(currentDateProvider);

        final Map<String, bool> mapForFreeze = {
          for (final e in diaryMap.entries) e.key: e.value.hasDiary,
        };

        final streakIsZero = _computeStreakIsZero(diaryMap, today);
        if (streakIsZero) {
          await ref.read(freezeProvider.notifier).restoreFreezesIfNeeded();
        } else {
          await ref
              .read(freezeProvider.notifier)
              .applyFreezeIfNeeded(today: today, diaryMap: mapForFreeze);
        }

        ref.invalidate(freezeProvider);
      }, fireImmediately: true);

      _streakAnalyticsSubscription = ref.listenManual(streakStateProvider, (
        previous,
        next,
      ) {
        final prevCount = previous?.value?.streakCount;
        final nextCount = next.value?.streakCount;
        if (prevCount == null || nextCount == null) return;
        if (prevCount == nextCount) return;

        if (nextCount == 0 && prevCount > 0) {
          AnalyticsService.logStreakBroken(streakLengthBeforeBreak: prevCount);
          return;
        }
        final milestone = AnalyticsService.milestoneCrossed(
          previous: prevCount,
          next: nextCount,
        );
        if (milestone != null) {
          AnalyticsService.logStreakMilestone(milestoneDays: milestone);
        }
      });
    });
  }

  @override
  void dispose() {
    _streakSubscription?.close();
    _streakAnalyticsSubscription?.close();
    super.dispose();
  }

  bool _computeStreakIsZero(Map<String, StreakDay> diaryMap, DateTime today) {
    final todayKey = today.toIso8601String().substring(0, 10);
    final yesterdayKey = today
        .subtract(const Duration(days: 1))
        .toIso8601String()
        .substring(0, 10);

    return !(diaryMap[todayKey]?.hasDiary == true ||
        diaryMap[yesterdayKey]?.hasDiary == true);
  }

  void _showFreezeBottomSheet(BuildContext context, StreakState state) {
    FreezeInfoBottomSheet.show(
      context,
      freezesAvailable: state.freezesAvailable,
      daysWrittenAfterFreeze: state.daysWrittenAfterFreeze,
      daysToRestore: state.daysToRestoreFreeze,
    );
  }

  Future<void> _openDiary(DateTime date) async {
    ref.invalidate(diaryEntryNotifierProvider(date));
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DiaryEntryScreen(date: date)),
    );
    ref.invalidate(allEntriesProvider);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final today = ref.watch(currentDateProvider);
    final streakAsync = ref.watch(streakStateProvider);
    final calendarAsync = ref.watch(calendarDaysProvider);

    final bothReady = streakAsync.hasValue && calendarAsync.hasValue;
    final hasError = streakAsync.hasError || calendarAsync.hasError;
    final lastDays = streakAsync.value?.last7Days ?? const [];
    final todayWritten = lastDays.isNotEmpty && lastDays.last.hasDiary;
    final offer = ref.watch(offerProvider).value;
    final width = MediaQuery.sizeOf(context).width;
    final twoPane = width >= koloExpandedWidth;
    final gutter = twoPane ? 0.0 : koloGutter(width);

    final header = !bothReady
        ? null
        : Column(
            children: [
              StreakView(
                streakState: streakAsync.value!,
                today: today,
                onFreezeTap: () =>
                    _showFreezeBottomSheet(context, streakAsync.value!),
                onDayTap: _openDiary,
              ),
              AnimatedSwitcher(
                duration: koloDuration(
                  context,
                  const Duration(milliseconds: 280),
                ),
                child: offer == null
                    ? const SizedBox(width: double.infinity)
                    : Padding(
                        key: ValueKey(offer),
                        padding: const EdgeInsets.fromLTRB(
                          KoloSpace.md,
                          0,
                          KoloSpace.md,
                          KoloSpace.sm,
                        ),
                        child: OfferCard(offer: offer),
                      ),
              ),
            ],
          );
    final calendar = !bothReady
        ? null
        : CalendarView(
            days: calendarAsync.value!,
            today: today,
            onDayTap: _openDiary,
            header: twoPane ? const SizedBox.shrink() : header!,
          );
    final writeButton = KoloBottomAction(
      label: todayWritten ? t.continueToday : t.writeToday,
      icon: Icons.edit_rounded,
      onPressed: bothReady ? () => _openDiary(DateTime.now()) : null,
    );

    return Scaffold(
      appBar: KoloAppBar(
        title: 'Journi',
        mark: const KoloMark(JourniApp.icon, size: 32, filled: true),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            tooltip: t.searchTooltip,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SearchScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            tooltip: KoloLocalizations.of(context).settingsTitle,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: hasError
          ? KoloErrorState(
              message: t.loadDiaryError,
              onRetry: () => ref.invalidate(allEntriesProvider),
            )
          // Wide windows put today (streak, chart, the write action) beside
          // the history instead of above it.
          : twoPane
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: _sidePaneWidth,
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView(
                          padding: EdgeInsets.zero,
                          children: [header ?? const _HeaderSkeleton()],
                        ),
                      ),
                      // The action centres itself in the width it is told,
                      // which here is the pane, not the window.
                      MediaQuery(
                        data: MediaQuery.of(
                          context,
                        ).copyWith(size: const Size(_sidePaneWidth, 0)),
                        child: writeButton,
                      ),
                    ],
                  ),
                ),
                Expanded(child: calendar ?? const KoloListSkeleton()),
              ],
            )
          : calendar ??
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: gutter),
                  child: const Column(
                    children: [
                      _HeaderSkeleton(),
                      Expanded(child: KoloListSkeleton()),
                    ],
                  ),
                ),
      bottomNavigationBar: hasError || twoPane ? null : writeButton,
    );
  }
}

class _HeaderSkeleton extends StatelessWidget {
  const _HeaderSkeleton();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.fromLTRB(KoloSpace.md, KoloSpace.sm, KoloSpace.md, 0),
    child: KoloSkeleton(
      width: double.infinity,
      height: 260,
      borderRadius: KoloRadius.container,
    ),
  );
}
