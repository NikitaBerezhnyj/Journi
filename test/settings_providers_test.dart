import 'package:kolo_app/kolo_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journi/features/reminders/data/notification_strings.dart';
import 'package:journi/features/reminders/providers/reminder_provider.dart';
import 'package:journi/features/diary/domain/diary_utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SharedPreferences prefs;

  Future<ProviderContainer> containerWith(Map<String, Object> values) async {
    SharedPreferences.setMockInitialValues(values);
    prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);
    return container;
  }

  group('reminders', () {
    test('are on at 21:00 by default', () async {
      final container = await containerWith({});
      final settings = container.read(reminderProvider);
      expect(settings.enabled, isTrue);
      expect(settings.time, const TimeOfDay(hour: 21, minute: 0));
    });

    test('a new time is saved and shown', () async {
      final container = await containerWith({});
      await container
          .read(reminderProvider.notifier)
          .setTime(const TimeOfDay(hour: 7, minute: 45));

      expect(
        container.read(reminderProvider).time,
        const TimeOfDay(hour: 7, minute: 45),
      );
      expect(prefs.getInt('reminder_hour'), 7);
      expect(prefs.getInt('reminder_minute'), 45);
    });

    test('saved settings are restored', () async {
      final container = await containerWith({
        'reminders_enabled': false,
        'reminder_hour': 6,
        'reminder_minute': 15,
      });
      final settings = container.read(reminderProvider);
      expect(settings.enabled, isFalse);
      expect(settings.time, const TimeOfDay(hour: 6, minute: 15));
    });
  });

  group('helpers', () {
    final today = DateTime(2026, 12, 3);

    test('only today or a day with an entry can be opened', () {
      expect(canOpenDiary(date: today, today: today, hasDiary: false), isTrue);
      expect(
        canOpenDiary(date: DateTime(2026, 12, 1), today: today, hasDiary: true),
        isTrue,
      );
      expect(
        canOpenDiary(
          date: DateTime(2026, 12, 1),
          today: today,
          hasDiary: false,
        ),
        isFalse,
      );
    });

    test('notification text falls back to English for other languages', () {
      expect(
        NotificationStrings.get('reminderEveningTitle', 'de'),
        NotificationStrings.get('reminderEveningTitle', 'en'),
      );
      expect(
        NotificationStrings.get('reminderEveningTitle', 'uk'),
        isNot(NotificationStrings.get('reminderEveningTitle', 'en')),
      );
    });
  });
}
