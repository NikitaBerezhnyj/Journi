import 'package:kolo_app/kolo_app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journi/features/diary/domain/diary_entry.dart';
import 'package:journi/features/diary/providers/diary_provider.dart';
import 'package:journi/features/streak/providers/freeze_provider.dart';
import 'package:journi/core/time/time_service_provider.dart';
import 'package:journi/features/backup/data/backup_format.dart';
import 'package:journi/core/utils/format.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/fake_db.dart';

final today = DateTime(2026, 12, 3);
DateTime daysAgo(int n) => DateTime(today.year, today.month, today.day - n);

void main() {
  useFakeDatabase();

  late SharedPreferences prefs;
  late ProviderContainer container;

  setUp(() async {
    // Reminders off keeps these tests away from the notification plugin;
    // scheduling has its own tests.
    SharedPreferences.setMockInitialValues({'reminders_enabled': false});
    prefs = await SharedPreferences.getInstance();
    container = ProviderContainer(
      overrides: [
        sharedPrefsProvider.overrideWithValue(prefs),
        currentDateProvider.overrideWithBuild((_, _) => today),
      ],
    );
    addTearDown(container.dispose);
  });

  Future<void> write(DateTime date, String text) async {
    final provider = diaryEntryNotifierProvider(date);
    await container.read(provider.future);
    await container.read(provider.notifier).save(text);
    await pumpEventQueue();
  }

  Future<void> seed(Map<int, String> textByDaysAgo) async {
    for (final MapEntry(key: n, value: text) in textByDaysAgo.entries) {
      await diaryRepository().upsertEntry(
        DiaryEntry(date: daysAgo(n), text: text, updatedAt: today),
      );
    }
  }

  group('DiaryRepository', () {
    test('stores, finds, lists newest first and deletes entries', () async {
      final service = diaryRepository();
      final first = await service.upsertEntry(
        DiaryEntry(date: daysAgo(1), text: 'Rain all day', updatedAt: today),
      );
      await service.upsertEntry(
        DiaryEntry(date: today, text: 'Sun', updatedAt: today),
      );

      expect(first.id, isNotNull);
      expect((await service.getEntryByDate(daysAgo(1)))!.text, 'Rain all day');
      expect(await service.getEntryByDate(daysAgo(5)), isNull);
      expect((await service.getAllEntries()).map((e) => e.text), [
        'Sun',
        'Rain all day',
      ]);

      await service.deleteEntry(first.id!);
      expect(await service.getEntryByDate(daysAgo(1)), isNull);
    });

    test('one entry per day: saving the same date again replaces it', () async {
      final service = diaryRepository();
      final saved = await service.upsertEntry(
        DiaryEntry(date: today, text: 'Draft', updatedAt: today),
      );
      await service.upsertEntry(
        DiaryEntry(id: saved.id, date: today, text: 'Final', updatedAt: today),
      );

      final all = await service.getAllEntries();
      expect(all, hasLength(1));
      expect(all.single.text, 'Final');
    });
  });

  group('writing an entry', () {
    test('a first save stores it and counts as a writing day', () async {
      await write(today, 'First page');

      expect(
        (await diaryRepository().getEntryByDate(today))!.text,
        'First page',
      );
      expect(prefs.getInt('last_entry_saved_at'), isNotNull);
    });

    test('editing keeps a single entry for the day', () async {
      await write(today, 'First page');
      await write(today, 'First page, edited');

      final all = await diaryRepository().getAllEntries();
      expect(all.single.text, 'First page, edited');
    });

    test('clearing the text deletes the entry', () async {
      await write(today, 'Oops');
      await write(today, '   ');

      expect(await diaryRepository().getAllEntries(), isEmpty);
      expect(container.read(diaryEntryNotifierProvider(today)).value, isNull);
    });

    test('a new entry moves freeze recovery forward', () async {
      await prefs.setInt('freeze_available', 1);
      await container.read(freezeProvider.future);

      await write(today, 'Back on track');

      final freeze = await container.read(freezeProvider.future);
      expect(freeze.daysWrittenAfterFreeze, 1);
    });

    test('importing a backup merges days and restores frozen days', () async {
      await write(daysAgo(1), 'Written here.');
      final backup = readBackup(
        journiBackup.decode(
          journiBackup.encode(
            backupData(
              [
                DiaryEntry(
                  date: daysAgo(3),
                  text: 'Only in the file.',
                  updatedAt: today,
                ),
                DiaryEntry(
                  date: daysAgo(1),
                  text: 'Written there.',
                  updatedAt: today,
                ),
              ],
              {dateKey(daysAgo(2))},
            ),
          ),
        ),
      );

      expect(await diaryRepository().importBackup(backup), 2);
      expect(await diaryRepository().importBackup(backup), 0);

      final texts = {
        for (final e in await diaryRepository().getAllEntries())
          dateKey(e.date): e.text,
      };
      expect(texts, {
        dateKey(daysAgo(3)): 'Only in the file.',
        dateKey(daysAgo(1)): 'Written here.\n\nWritten there.',
      });
      container.invalidate(freezeProvider);
      final freeze = await container.read(freezeProvider.future);
      expect(freeze.freezeUsedDates, {dateKey(daysAgo(2))});
    });
  });

  group('streak and calendar', () {
    test('streak counts written days and ignores blank ones', () async {
      await seed({0: 'Today', 1: 'Yesterday', 2: '  ', 3: 'Earlier'});

      final streak = await waitFor(container, streakStateProvider);
      expect(streak.streakCount, 2);
      expect(streak.last7Days.last.hasDiary, isTrue);
    });

    test('a freeze applied over a missed day keeps the streak', () async {
      await seed({0: 'Today', 2: 'Two days ago'});
      await container.read(freezeProvider.future);

      await container
          .read(freezeProvider.notifier)
          .applyFreezeIfNeeded(
            today: today,
            diaryMap: {dateKey(today): true, dateKey(daysAgo(2)): true},
          );

      final streak = await waitFor(container, streakStateProvider);
      expect(streak.streakCount, 2);
      expect(streak.freezesAvailable, 1);

      final calendar = await waitFor(container, calendarDaysProvider);
      final frozenDay = calendar[dateKey(daysAgo(1))]!;
      expect(frozenDay.isFrozen, isTrue);
      expect(frozenDay.hasDiary, isFalse);
      expect(calendar[dateKey(today)]!.hasDiary, isTrue);
    });
  });
}

/// Reads a provider that wraps async data, waiting until it has a value.
Future<T> waitFor<T>(
  ProviderContainer container,
  ProviderListenable<AsyncValue<T>> provider,
) async {
  final sub = container.listen(provider, (_, _) {});
  addTearDown(sub.close);
  while (!sub.read().hasValue) {
    await pumpEventQueue();
  }
  return sub.read().requireValue;
}
