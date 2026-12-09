import 'package:kolo_app/kolo_app.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journi/features/diary/providers/diary_provider.dart';
import 'package:journi/features/home/providers/offer_provider.dart';
import 'package:journi/features/reminders/providers/reminder_provider.dart';
import 'package:journi/core/time/time_service_provider.dart';
import 'package:journi/features/streak/domain/streak_day.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _channel = MethodChannel('dexterous.com/flutter/local_notifications');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('order and pacing', () {
    Offer? next({
      int days = 1,
      Set<Offer> answered = const {},
      bool answeredToday = false,
      bool allowed = false,
      bool locked = false,
    }) => nextOffer(
      daysWritten: days,
      answered: answered,
      answeredToday: answeredToday,
      notificationsAllowed: allowed,
      lockEnabled: locked,
    );

    test('an empty diary is offered a restore first', () {
      expect(next(days: 0), Offer.restore);
    });

    test('the restore is gone once there is an entry', () {
      expect(next(days: 1), isNot(Offer.restore));
    });

    test('reminders after the first written day', () {
      expect(next(days: 1), Offer.reminder);
    });

    test('the lock waits for a second written day', () {
      expect(next(days: 1, answered: {Offer.reminder}), isNull);
      expect(next(days: 2, answered: {Offer.reminder}), Offer.lock);
    });

    test('a copy is offered after a week of writing', () {
      const earlier = {Offer.reminder, Offer.lock};
      expect(next(days: 6, answered: earlier), isNull);
      expect(next(days: 7, answered: earlier), Offer.backup);
    });

    test('at most one new offer a day', () {
      expect(next(days: 9, answeredToday: true), isNull);
    });

    test('skips what is already set up', () {
      expect(next(days: 2, allowed: true, locked: true), isNull);
      expect(next(days: 7, allowed: true, locked: true), Offer.backup);
    });

    test('everything answered means no more cards', () {
      expect(next(days: 30, answered: Offer.values.toSet()), isNull);
    });
  });

  group('reminder answers', () {
    var allowed = false;
    late SharedPreferences prefs;

    setUpAll(AndroidFlutterLocalNotificationsPlugin.registerWith);

    setUp(() async {
      allowed = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            _channel,
            (call) async => switch (call.method) {
              'areNotificationsEnabled' => allowed,
              'requestNotificationsPermission' => allowed,
              _ => null,
            },
          );
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
    });

    ProviderContainer home(DateTime today) {
      final container = ProviderContainer(
        overrides: [
          sharedPrefsProvider.overrideWithValue(prefs),
          currentDateProvider.overrideWithBuild((_, _) => today),
          calendarDaysProvider.overrideWithValue(
            AsyncData({
              '2026-12-01': StreakDay(
                date: DateTime(2026, 12, 1),
                hasDiary: true,
              ),
              '2026-12-02': StreakDay(
                date: DateTime(2026, 12, 2),
                hasDiary: true,
              ),
            }),
          ),
        ],
      );
      addTearDown(container.dispose);
      return container;
    }

    final today = DateTime(2026, 12, 3);
    final tomorrow = DateTime(2026, 12, 4);

    test(
      '"Not now" turns reminders off; the lock comes the next day',
      () async {
        final c = home(today);
        expect(await c.read(offerProvider.future), Offer.reminder);

        await c.read(offerProvider.notifier).decline(Offer.reminder);
        expect(c.read(reminderProvider).enabled, isFalse);
        expect(await home(today).read(offerProvider.future), isNull);
        expect(await home(tomorrow).read(offerProvider.future), Offer.lock);
      },
    );

    test('a refused permission leaves reminders off', () async {
      final c = home(today);
      await c.read(offerProvider.future);

      expect(await c.read(offerProvider.notifier).acceptReminder(), isFalse);
      expect(c.read(reminderProvider).enabled, isFalse);
    });

    test('a granted permission turns reminders on', () async {
      final c = home(today);
      await c.read(offerProvider.future);
      allowed = true;

      expect(await c.read(offerProvider.notifier).acceptReminder(), isTrue);
      expect(c.read(reminderProvider).enabled, isTrue);
    });
  });
}
