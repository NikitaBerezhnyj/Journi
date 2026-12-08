import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journi/features/reminders/data/notification_service.dart';
import 'package:journi/features/reminders/data/notification_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

const _channel = MethodChannel('dexterous.com/flutter/local_notifications');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final calls = <MethodCall>[];

  setUpAll(() {
    tz_data.initializeTimeZones();
    tz.setLocalLocation(tz.UTC);
    AndroidFlutterLocalNotificationsPlugin.registerWith();
  });

  setUp(() {
    calls.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, (call) async {
          calls.add(call);
          return call.method == 'pendingNotificationRequests' ? [] : null;
        });
  });

  Future<SharedPreferences> prefsWith(Map<String, Object> values) async {
    SharedPreferences.setMockInitialValues(values);
    return SharedPreferences.getInstance();
  }

  /// Scheduled reminders by payload, with the moment each will fire.
  Map<String, DateTime> scheduled() => {
    for (final call in calls.where((c) => c.method == 'zonedSchedule'))
      call.arguments['payload'] as String: DateTime.parse(
        call.arguments['scheduledDateTimeISO8601'] as String,
      ),
  };

  DateTime eveningAfter(DateTime day, int days, int hour, int minute) =>
      DateTime(day.year, day.month, day.day + days, hour, minute).toUtc();

  test('after an entry, schedules every reminder at the chosen time', () async {
    final savedAt = DateTime.now();
    final prefs = await prefsWith({'reminder_hour': 19, 'reminder_minute': 30});

    await NotificationService.rescheduleAfterEntry(
      savedAt: savedAt,
      freezesAvailable: 2,
      prefs: prefs,
    );

    expect(calls.first.method, 'cancelAll');
    expect(scheduled(), {
      'reminder_24h': savedAt.add(const Duration(hours: 24)).toUtc(),
      'reminder_evening': eveningAfter(savedAt, 1, 19, 30),
      'reminder_freeze_warning': eveningAfter(savedAt, 2, 19, 30),
      'reminder_streak_lost': savedAt.add(const Duration(days: 4)).toUtc(),
    });
  });

  test(
    'defaults to 21:00 and skips the freeze warning with none left',
    () async {
      final savedAt = DateTime.now();

      await NotificationService.rescheduleAfterEntry(
        savedAt: savedAt,
        freezesAvailable: 0,
        prefs: await prefsWith({}),
      );

      final s = scheduled();
      expect(s.keys, isNot(contains('reminder_freeze_warning')));
      expect(s['reminder_evening'], eveningAfter(savedAt, 1, 21, 0));
      expect(
        s['reminder_streak_lost'],
        savedAt.add(const Duration(days: 2)).toUtc(),
      );
    },
  );

  test('reminders that would fire in the past are skipped', () async {
    await NotificationService.rescheduleAfterEntry(
      savedAt: DateTime.now().subtract(const Duration(days: 10)),
      freezesAvailable: 2,
      prefs: await prefsWith({}),
    );

    expect(scheduled(), isEmpty);
  });

  test('turned off: nothing is scheduled after an entry', () async {
    await NotificationService.rescheduleAfterEntry(
      savedAt: DateTime.now(),
      freezesAvailable: 2,
      prefs: await prefsWith({'reminders_enabled': false}),
    );

    expect(calls, isEmpty);
  });

  test('applying settings cancels everything when turned off', () async {
    await NotificationService.applySettings(
      await prefsWith({'reminders_enabled': false}),
    );

    expect(calls.map((c) => c.method), ['cancelAll']);
  });

  test('applying settings reschedules from the last saved entry', () async {
    final savedAt = DateTime.now();
    await NotificationService.applySettings(
      await prefsWith({
        'last_entry_saved_at': savedAt.millisecondsSinceEpoch,
        'reminder_hour': 8,
        'reminder_minute': 0,
      }),
    );

    expect(scheduled()['reminder_evening'], eveningAfter(savedAt, 1, 8, 0));
  });

  test('applying settings before any entry schedules nothing', () async {
    await NotificationService.applySettings(await prefsWith({}));
    expect(calls, isEmpty);
  });

  test('reminders use the app language', () async {
    await NotificationService.rescheduleAfterEntry(
      savedAt: DateTime.now(),
      freezesAvailable: 2,
      prefs: await prefsWith({'locale': 'en'}),
    );

    final evening = calls.firstWhere(
      (c) => c.arguments?['payload'] == 'reminder_evening',
    );
    expect(evening.arguments['title'], 'Day is almost over');
  });

  test('without a chosen language they follow the system one', () async {
    TestWidgetsFlutterBinding.instance.platformDispatcher.localeTestValue =
        const Locale('es');
    addTearDown(
      TestWidgetsFlutterBinding
          .instance
          .platformDispatcher
          .clearLocaleTestValue,
    );

    await NotificationService.rescheduleAfterEntry(
      savedAt: DateTime.now(),
      freezesAvailable: 2,
      prefs: await prefsWith({}),
    );

    final evening = calls.firstWhere(
      (c) => c.arguments?['payload'] == 'reminder_evening',
    );
    expect(
      evening.arguments['title'],
      NotificationStrings.get('reminderEveningTitle', 'es'),
    );
  });
}
