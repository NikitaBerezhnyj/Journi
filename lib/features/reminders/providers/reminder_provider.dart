import 'package:kolo_app/kolo_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:journi/features/reminders/data/notification_service.dart';

typedef ReminderSettings = ({bool enabled, TimeOfDay time});

class ReminderNotifier extends Notifier<ReminderSettings> {
  @override
  ReminderSettings build() {
    final prefs = ref.read(sharedPrefsProvider);
    return (
      enabled: prefs.getBool(NotificationService.enabledKey) ?? true,
      time: TimeOfDay(
        hour:
            prefs.getInt(NotificationService.hourKey) ??
            NotificationService.defaultHour,
        minute:
            prefs.getInt(NotificationService.minuteKey) ??
            NotificationService.defaultMinute,
      ),
    );
  }

  /// Returns false when the system refused notification permission.
  Future<bool> setEnabled(bool enabled) async {
    if (enabled && await NotificationService.requestPermission() == false) {
      return false;
    }
    final prefs = ref.read(sharedPrefsProvider);
    await prefs.setBool(NotificationService.enabledKey, enabled);
    state = (enabled: enabled, time: state.time);
    await NotificationService.applySettings(prefs);
    return true;
  }

  Future<void> setTime(TimeOfDay time) async {
    final prefs = ref.read(sharedPrefsProvider);
    await prefs.setInt(NotificationService.hourKey, time.hour);
    await prefs.setInt(NotificationService.minuteKey, time.minute);
    state = (enabled: state.enabled, time: time);
    await NotificationService.applySettings(prefs);
  }
}

final reminderProvider = NotifierProvider<ReminderNotifier, ReminderSettings>(
  ReminderNotifier.new,
);
