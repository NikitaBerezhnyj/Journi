import 'package:journi/core/db/app_database.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journi/features/streak/data/freeze_service.dart';
import 'package:journi/core/utils/format.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/fake_db.dart';

final today = DateTime(2026, 12, 3);
DateTime daysAgo(int n) => DateTime(today.year, today.month, today.day - n);

Map<String, bool> writtenDaysAgo(List<int> days) => {
  for (final n in days) dateKey(daysAgo(n)): true,
};

void main() {
  useFakeDatabase();

  late FreezeService service;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    service = FreezeService(
      await SharedPreferences.getInstance(),
      openAppDatabase(),
    );
  });

  Future<bool> apply(List<int> writtenAgo) => service.applyFreezeIfNeeded(
    today: today,
    diaryMap: writtenDaysAgo(writtenAgo),
  );

  test('starts with all freezes available', () async {
    expect(service.getFreezesAvailable(), FreezeService.maxFreezes);
    expect(await service.getFreezeUsedDates(), isEmpty);
  });

  test('covers a missed day with one freeze', () async {
    expect(await apply([2]), isTrue);
    expect(await service.getFreezeUsedDates(), {dateKey(daysAgo(1))});
    expect(service.getFreezesAvailable(), 1);
  });

  test('covers two missed days with both freezes', () async {
    expect(await apply([3]), isTrue);
    expect(await service.getFreezeUsedDates(), {
      dateKey(daysAgo(2)),
      dateKey(daysAgo(1)),
    });
    expect(service.getFreezesAvailable(), 0);
  });

  test('does nothing when the gap is longer than the freezes left', () async {
    expect(await apply([4]), isFalse);
    expect(await service.getFreezeUsedDates(), isEmpty);
    expect(service.getFreezesAvailable(), 2);
  });

  test('does nothing without a gap or without any history', () async {
    expect(await apply([1]), isFalse);
    expect(await apply([]), isFalse);
    expect(await service.getFreezeUsedDates(), isEmpty);
  });

  test('a day frozen earlier only costs one freeze', () async {
    // Yesterday-but-one was frozen on an earlier visit; only yesterday is new.
    await service.applyFreezeIfNeeded(
      today: daysAgo(1),
      diaryMap: writtenDaysAgo([3]),
    );
    expect(service.getFreezesAvailable(), 1);

    expect(await apply([3]), isTrue);
    expect(service.getFreezesAvailable(), 0);
    expect(await service.getFreezeUsedDates(), {
      dateKey(daysAgo(2)),
      dateKey(daysAgo(1)),
    });
  });

  test('three written days after a freeze earn one back', () async {
    await apply([2]);
    await service.recordWritingDay();
    await service.recordWritingDay();
    expect(service.getFreezesAvailable(), 1);
    expect(service.getDaysWrittenAfterFreeze(), 2);

    await service.recordWritingDay();
    expect(service.getFreezesAvailable(), 2);
    expect(service.getDaysWrittenAfterFreeze(), 0);
  });

  test('writing with full freezes keeps the counter at zero', () async {
    await service.recordWritingDay();
    expect(service.getFreezesAvailable(), 2);
    expect(service.getDaysWrittenAfterFreeze(), 0);
  });

  test('restoring refills freezes and resets progress', () async {
    await apply([3]);
    await service.recordWritingDay();
    await service.restoreFreezesIfNeeded();
    expect(service.getFreezesAvailable(), 2);
    expect(service.getDaysWrittenAfterFreeze(), 0);
  });
}
