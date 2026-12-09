import 'package:kolo_app/kolo_app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:journi/features/reminders/data/notification_service.dart';
import 'package:journi/features/diary/providers/diary_provider.dart';
import 'package:journi/features/lock/providers/lock_provider.dart';
import 'package:journi/features/reminders/providers/reminder_provider.dart';
import 'package:journi/core/time/time_service_provider.dart';

/// Features that live in Settings, offered once on home when they matter.
enum Offer { restore, reminder, lock, backup }

/// Each offer waits for its moment: a restore while the diary is empty,
/// reminders after the first written day,
/// the lock once there is a little history to protect, a copy after a week
/// of writing. At most one new offer a day, so home never nags.
Offer? nextOffer({
  required int daysWritten,
  required Set<Offer> answered,
  required bool answeredToday,
  required bool notificationsAllowed,
  required bool lockEnabled,
}) {
  if (answeredToday) return null;
  bool due(Offer offer) => switch (offer) {
    Offer.restore => daysWritten == 0,
    Offer.reminder => daysWritten >= 1 && !notificationsAllowed,
    Offer.lock => daysWritten >= 2 && !lockEnabled,
    Offer.backup => daysWritten >= 7,
  };
  for (final offer in Offer.values) {
    if (!answered.contains(offer) && due(offer)) return offer;
  }
  return null;
}

class OfferNotifier extends AsyncNotifier<Offer?> {
  static const _lastAnsweredKey = 'offer_last_answered';
  static String _answeredKey(Offer offer) => 'offer_${offer.name}_answered';
  static String _dayKey(DateTime day) => day.toIso8601String().substring(0, 10);

  @override
  Future<Offer?> build() async {
    final prefs = ref.read(sharedPrefsProvider);
    final days = ref.watch(calendarDaysProvider).value ?? const {};
    final today = ref.watch(currentDateProvider);
    // Read, not watched: setting the PIN from the lock offer must not take the
    // card away before it asks about fingerprint.
    final lockEnabled = ref.read(lockProvider).enabled;
    final daysWritten = days.values.where((d) => d.hasDiary).length;
    return nextOffer(
      daysWritten: daysWritten,
      answered: {
        for (final offer in Offer.values)
          if (prefs.getBool(_answeredKey(offer)) ?? false) offer,
      },
      answeredToday: prefs.getString(_lastAnsweredKey) == _dayKey(today),
      notificationsAllowed: await NotificationService.permissionGranted(),
      lockEnabled: lockEnabled,
    );
  }

  /// Returns false when the system refused notification permission.
  Future<bool> acceptReminder() async {
    final reminders = ref.read(reminderProvider.notifier);
    final granted = await reminders.setEnabled(true);
    if (!granted) await reminders.setEnabled(false);
    await answer(Offer.reminder);
    return granted;
  }

  Future<void> decline(Offer offer) async {
    // Reminders default to on; without permission that switch would lie.
    if (offer == Offer.reminder) {
      await ref.read(reminderProvider.notifier).setEnabled(false);
    }
    await answer(offer);
  }

  Future<void> answer(Offer offer) async {
    final prefs = ref.read(sharedPrefsProvider);
    await prefs.setBool(_answeredKey(offer), true);
    await prefs.setString(
      _lastAnsweredKey,
      _dayKey(ref.read(currentDateProvider)),
    );
    state = const AsyncData(null);
  }
}

final offerProvider = AsyncNotifierProvider<OfferNotifier, Offer?>(
  OfferNotifier.new,
);
