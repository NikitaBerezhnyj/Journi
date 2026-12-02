import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journi/constants/notification_strings.dart';
import 'package:journi/providers/locale_provider.dart';
import 'package:journi/providers/reminder_provider.dart';
import 'package:journi/providers/shared_prefs_provider.dart';
import 'package:journi/providers/theme_provider.dart';
import 'package:journi/utils/diary_utils.dart';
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

  group('theme', () {
    test(
      'follows the system until chosen, then remembers the choice',
      () async {
        var container = await containerWith({});
        expect(await container.read(themeProvider.future), ThemeMode.system);

        await container.read(themeProvider.notifier).setTheme(ThemeMode.dark);
        expect(container.read(themeProvider).value, ThemeMode.dark);

        container = ProviderContainer(
          overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
        );
        addTearDown(container.dispose);
        expect(await container.read(themeProvider.future), ThemeMode.dark);
      },
    );

    test('an unknown saved value falls back to system', () async {
      final container = await containerWith({'theme': 'ThemeMode.sepia'});
      expect(await container.read(themeProvider.future), ThemeMode.system);
    });
  });

  group('language', () {
    test('uses the saved language', () async {
      final container = await containerWith({'locale': 'fr'});
      expect(await container.read(localeProvider.future), const Locale('fr'));
    });

    test('first launch picks a supported language and saves it', () async {
      final container = await containerWith({});
      final locale = await container.read(localeProvider.future);

      expect(['en', 'uk', 'es', 'fr'], contains(locale!.languageCode));
      expect(prefs.getString('locale'), locale.languageCode);
    });

    test('changing the language saves it', () async {
      final container = await containerWith({'locale': 'en'});
      await container.read(localeProvider.future);

      await container
          .read(localeProvider.notifier)
          .setLocale(const Locale('uk'));

      expect(container.read(localeProvider).value, const Locale('uk'));
      expect(prefs.getString('locale'), 'uk');
    });
  });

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
