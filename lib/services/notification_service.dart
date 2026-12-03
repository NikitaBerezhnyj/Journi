import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;
import '../constants/notification_strings.dart';
import 'analytics_service.dart';

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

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

  static Future<void> init() async {
    tz_data.initializeTimeZones();

    String localTimezone = await FlutterTimezone.getLocalTimezone();
    if (localTimezone == 'Europe/Kiev') localTimezone = 'Europe/Kyiv';
    try {
      tz.setLocalLocation(tz.getLocation(localTimezone));
    } catch (_) {
      tz.setLocalLocation(tz.UTC);
    }

    const android = AndroidInitializationSettings('@drawable/ic_notification');
    const ios = DarwinInitializationSettings();
    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    final launchDetails = await _plugin.getNotificationAppLaunchDetails();
    if (launchDetails?.didNotificationLaunchApp ?? false) {
      final payload = launchDetails?.notificationResponse?.payload;
      if (payload != null) {
        AnalyticsService.logNotificationOpened(type: payload);
      }
    }
  }

  static Future<bool> permissionGranted() async =>
      await _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.areNotificationsEnabled() ??
      true;

  /// Asked only where reminders are turned on, where the reason is clear,
  /// never at launch.
  static Future<bool?> requestPermission() async {
    final granted = await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
    if (granted != null) {
      AnalyticsService.logNotificationPermission(granted: granted);
    }
    return granted;
  }

  /// Applies the reminder switch and time from Settings to what is scheduled.
  static Future<void> applySettings(SharedPreferences prefs) async {
    if (!(prefs.getBool(enabledKey) ?? true)) {
      await _plugin.cancelAll();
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

  static void _onNotificationTapped(NotificationResponse response) {
    final payload = response.payload;
    if (payload != null) {
      AnalyticsService.logNotificationOpened(type: payload);
    }
  }

  static Future<void> rescheduleAfterEntry({
    required DateTime savedAt,
    required int freezesAvailable,
    required SharedPreferences prefs,
  }) async {
    final enabled = prefs.getBool(enabledKey) ?? true;

    if (!enabled) return;

    final locale = prefs.getString('locale') ?? 'uk';

    await _scheduleAll(
      savedAt: savedAt,
      locale: locale,
      freezesAvailable: freezesAvailable,
      hour: prefs.getInt(hourKey) ?? defaultHour,
      minute: prefs.getInt(minuteKey) ?? defaultMinute,
    );
  }

  static Future<void> rescheduleLocale({
    required DateTime lastSavedAt,
    required int freezesAvailable,
    required SharedPreferences prefs,
  }) async {
    final pending = await _plugin.pendingNotificationRequests();
    if (pending.isEmpty) return;
    await rescheduleAfterEntry(
      savedAt: lastSavedAt,
      freezesAvailable: freezesAvailable,
      prefs: prefs,
    );
  }

  static Future<void> _scheduleAll({
    required DateTime savedAt,
    required String locale,
    required int freezesAvailable,
    required int hour,
    required int minute,
  }) async {
    await _plugin.cancelAll();
    await _scheduleIfFuture(
      id: _id24h,
      title: NotificationStrings.get('reminder24hTitle', locale),
      body: NotificationStrings.get('reminder24hBody', locale),
      scheduledDate: savedAt.add(const Duration(hours: 24)),
      locale: locale,
      payload: _payload24h,
    );

    await _scheduleIfFuture(
      id: _idEvening,
      title: NotificationStrings.get('reminderEveningTitle', locale),
      body: NotificationStrings.get('reminderEveningBody', locale),
      scheduledDate: _nextEvening(savedAt, hour, minute),
      locale: locale,
      payload: _payloadEvening,
    );

    if (freezesAvailable > 0) {
      final freezeWarningDay = savedAt.add(Duration(days: freezesAvailable));
      await _scheduleIfFuture(
        id: _idFreezeWarning,
        title: NotificationStrings.get('reminderFreezeWarningTitle', locale),
        body: NotificationStrings.get('reminderFreezeWarningBody', locale),
        scheduledDate: _nextEvening(
          freezeWarningDay.subtract(const Duration(days: 1)),
          hour,
          minute,
        ),
        locale: locale,
        payload: _payloadFreezeWarning,
      );
    }

    await _scheduleIfFuture(
      id: _idStreakLost,
      title: NotificationStrings.get('reminderStreakLostTitle', locale),
      body: NotificationStrings.get('reminderStreakLostBody', locale),
      scheduledDate: savedAt.add(Duration(days: freezesAvailable + 2)),
      locale: locale,
      payload: _payloadStreakLost,
    );
  }

  static Future<void> _scheduleIfFuture({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    required String locale,
    required String payload,
  }) async {
    final now = DateTime.now();
    if (scheduledDate.isBefore(now)) return;
    final channelName = NotificationStrings.get('channelName', locale);
    final channelDesc = NotificationStrings.get('channelDescription', locale);
    final tzDate = tz.TZDateTime.from(scheduledDate, tz.local);
    await _plugin.zonedSchedule(
      id,
      title,
      body,
      tzDate,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          channelName,
          channelDescription: channelDesc,
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      // Exact alarms need a permission Android 14+ no longer grants by
      // default; a reminder does not need to-the-second timing.
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: payload,
    );
  }

  static DateTime _nextEvening(DateTime savedAt, int hour, int minute) {
    final nextDay = DateTime(savedAt.year, savedAt.month, savedAt.day + 1);
    return DateTime(nextDay.year, nextDay.month, nextDay.day, hour, minute);
  }
}
