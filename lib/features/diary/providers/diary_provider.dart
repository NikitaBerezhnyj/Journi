import 'package:kolo_app/kolo_app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:journi/features/streak/providers/freeze_provider.dart';
import 'package:journi/core/time/time_service_provider.dart';
import 'package:journi/features/diary/data/diary_service.dart';
import 'package:journi/features/streak/domain/streak_utils.dart';
import 'package:journi/features/diary/domain/diary_entry.dart';
import 'package:journi/features/reminders/data/notification_service.dart';
import 'package:journi/features/streak/domain/streak_day.dart';
import 'package:journi/features/streak/domain/streak_state.dart';

final allEntriesProvider = FutureProvider<List<DiaryEntry>>((ref) {
  return ref.read(diaryServiceProvider).getAllEntries();
});

final entryForDateProvider = FutureProvider.family<DiaryEntry?, DateTime>((
  ref,
  date,
) {
  return ref.read(diaryServiceProvider).getEntryByDate(date);
});

final streakDaysMapProvider = Provider<AsyncValue<Map<String, StreakDay>>>((
  ref,
) {
  return ref.watch(allEntriesProvider).whenData((entries) {
    return {
      for (final e in entries)
        e.date.toIso8601String().substring(0, 10): StreakDay(
          date: e.date,
          hasDiary: e.text.trim().isNotEmpty,
        ),
    };
  });
});

final streakStateProvider = Provider<AsyncValue<StreakState>>((ref) {
  final today = ref.watch(currentDateProvider);
  final diaryAsync = ref.watch(streakDaysMapProvider);
  final freezeAsync = ref.watch(freezeProvider);

  return diaryAsync.whenData((diaryMap) {
    final freeze = freezeAsync.value;
    return computeStreakState(
      today: today,
      diaryMap: diaryMap,
      freezeUsedDates: freeze?.freezeUsedDates ?? {},
      freezesAvailable: freeze?.freezesAvailable ?? 2,
      daysWrittenAfterFreeze: freeze?.daysWrittenAfterFreeze ?? 0,
    );
  });
});

final calendarDaysProvider = Provider<AsyncValue<Map<String, StreakDay>>>((
  ref,
) {
  final diaryAsync = ref.watch(streakDaysMapProvider);
  final freezeAsync = ref.watch(freezeProvider);

  return diaryAsync.whenData((map) {
    final frozenDates = freezeAsync.value?.freezeUsedDates ?? {};

    return {
      for (final e in map.entries)
        e.key: StreakDay(
          date: e.value.date,
          hasDiary: e.value.hasDiary,
          isFrozen: frozenDates.contains(e.key),
        ),
      for (final dateStr in frozenDates)
        if (!map.containsKey(dateStr))
          dateStr: StreakDay(
            date: DateTime.parse(dateStr),
            hasDiary: false,
            isFrozen: true,
          ),
    };
  });
});

class DiaryEntryNotifier extends AsyncNotifier<DiaryEntry?> {
  DiaryEntryNotifier(this.date);

  final DateTime date;

  @override
  Future<DiaryEntry?> build() async {
    return ref.read(diaryServiceProvider).getEntryByDate(date);
  }

  Future<void> save(String text) async {
    final current = state.value;
    final trimmed = text.trim();

    if (trimmed.isEmpty) {
      if (current?.id != null) {
        await ref.read(diaryServiceProvider).deleteEntry(current!.id!);
      }
      state = const AsyncData(null);
      return;
    }

    final isNew = current?.id == null;
    final now = DateTime.now();

    final entry = DiaryEntry(
      id: current?.id,
      date: date,
      text: text,
      updatedAt: now,
    );

    final saved = await ref.read(diaryServiceProvider).upsertEntry(entry);
    state = AsyncData(saved);

    if (isNew) {
      ref.read(freezeProvider.notifier).recordWritingDay();
      final freezeState = ref.read(freezeProvider).value;
      final freezesAvailable = freezeState?.freezesAvailable ?? 2;
      final prefs = ref.read(sharedPrefsProvider);
      prefs.setInt('last_entry_saved_at', now.millisecondsSinceEpoch);
      NotificationService.rescheduleAfterEntry(
        savedAt: now,
        freezesAvailable: freezesAvailable,
        prefs: prefs,
      );
    }
  }
}

final diaryEntryNotifierProvider =
    AsyncNotifierProvider.family<DiaryEntryNotifier, DiaryEntry?, DateTime>(
      DiaryEntryNotifier.new,
    );
