import 'dart:ui';

import 'package:kolo_app/kolo_app.dart';
import 'package:kolo_notifications/kolo_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:journi/core/analytics/analytics_service.dart';

class NotificationService {
  static final _notifications = KoloNotifications();

  static const _channelId = 'journi_reminders';
  static const _id24h = 1;
  static const _idEvening = 2;
  static const _idFreezeWarning = 3;
  static const _idStreakLost = 4;

  static const enabledKey = 'reminders_enabled';
  static const hourKey = 'reminder_hour';
  static const minuteKey = 'reminder_minute';
  static const defaultHour = 21;
  static const defaultMinute = 0;

  static const _payload24h = 'reminder_24h';
  static const _payloadEvening = 'reminder_evening';
  static const _payloadFreezeWarning = 'reminder_freeze_warning';
  static const _payloadStreakLost = 'reminder_streak_lost';

  static Future<void> init() => _notifications.init(
    onTap: (payload) => AnalyticsService.logNotificationOpened(type: payload),
  );

  static Future<bool> permissionGranted() => _notifications.permissionGranted();

  /// Asked only where reminders are turned on, where the reason is clear,
  /// never at launch.
  static Future<bool?> requestPermission() async {
    final granted = await _notifications.requestPermission();
    if (granted != null) {
      AnalyticsService.logNotificationPermission(granted: granted);
    }
    return granted;
  }

  /// Applies the reminder switch and time from Settings to what is scheduled.
  static Future<void> applySettings(SharedPreferences prefs) async {
    if (!(prefs.getBool(enabledKey) ?? true)) {
      await _notifications.cancelAll();
      return;
    }
    final lastSavedMillis = prefs.getInt('last_entry_saved_at');
    if (lastSavedMillis == null) return;
    await rescheduleAfterEntry(
      savedAt: DateTime.fromMillisecondsSinceEpoch(lastSavedMillis),
      freezesAvailable: prefs.getInt('freeze_available') ?? 2,
      prefs: prefs,
    );
  }

  static Future<void> rescheduleAfterEntry({
    required DateTime savedAt,
    required int freezesAvailable,
    required SharedPreferences prefs,
  }) async {
    final enabled = prefs.getBool(enabledKey) ?? true;

    if (!enabled) return;

    await _scheduleAll(
      savedAt: savedAt,
      t: lookupAppLocalizations(Locale(koloLanguageCode(prefs))),
      freezesAvailable: freezesAvailable,
      hour: prefs.getInt(hourKey) ?? defaultHour,
      minute: prefs.getInt(minuteKey) ?? defaultMinute,
    );
  }

  /// Rewrites pending reminders in the newly chosen language.
  static Future<void> rescheduleLocale(SharedPreferences prefs) async {
    if (!await _notifications.hasPending()) return;
    await applySettings(prefs);
  }

  static Future<void> _scheduleAll({
    required DateTime savedAt,
    required AppLocalizations t,
    required int freezesAvailable,
    required int hour,
    required int minute,
  }) async {
    await _notifications.cancelAll();
    final channel = KoloChannel(
      id: _channelId,
      name: t.reminderChannelName,
      description: t.reminderChannelDescription,
    );
    await _notifications.schedule(
      id: _id24h,
      title: t.reminder24hTitle,
      body: t.reminder24hBody,
      when: savedAt.add(const Duration(hours: 24)),
      channel: channel,
      payload: _payload24h,
    );

    await _notifications.schedule(
      id: _idEvening,
      title: t.reminderEveningTitle,
      body: t.reminderEveningBody,
      when: _nextEvening(savedAt, hour, minute),
      channel: channel,
      payload: _payloadEvening,
    );

    if (freezesAvailable > 0) {
      final freezeWarningDay = savedAt.add(Duration(days: freezesAvailable));
      await _notifications.schedule(
        id: _idFreezeWarning,
        title: t.reminderFreezeWarningTitle,
        body: t.reminderFreezeWarningBody,
        when: _nextEvening(
          freezeWarningDay.subtract(const Duration(days: 1)),
          hour,
          minute,
        ),
        channel: channel,
        payload: _payloadFreezeWarning,
      );
    }

    await _notifications.schedule(
      id: _idStreakLost,
      title: t.reminderStreakLostTitle,
      body: t.reminderStreakLostBody,
      when: savedAt.add(Duration(days: freezesAvailable + 2)),
      channel: channel,
      payload: _payloadStreakLost,
    );
  }

  static DateTime _nextEvening(DateTime savedAt, int hour, int minute) {
    final nextDay = DateTime(savedAt.year, savedAt.month, savedAt.day + 1);
    return DateTime(nextDay.year, nextDay.month, nextDay.day, hour, minute);
  }
}
