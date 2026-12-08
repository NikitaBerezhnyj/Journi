import 'package:kolo_app/kolo_app.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:journi/features/lock/data/app_lock.dart';

typedef LockState = ({bool enabled, bool biometric, bool locked});

class LockNotifier extends Notifier<LockState> with WidgetsBindingObserver {
  // Long enough to survive the share sheet or a glance at another app.
  static const _grace = Duration(seconds: 30);

  late AppLock lock;
  DateTime? _leftAt;

  @override
  LockState build() {
    lock = AppLock(ref.read(sharedPrefsProvider));
    WidgetsBinding.instance.addObserver(this);
    ref.onDispose(() => WidgetsBinding.instance.removeObserver(this));
    return (
      enabled: lock.enabled,
      biometric: lock.biometric,
      locked: lock.enabled,
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused) {
      _leftAt ??= DateTime.now();
    } else if (state == AppLifecycleState.resumed) {
      final leftAt = _leftAt;
      _leftAt = null;
      if (this.state.enabled &&
          leftAt != null &&
          DateTime.now().difference(leftAt) >= _grace) {
        this.state = (
          enabled: true,
          biometric: this.state.biometric,
          locked: true,
        );
      }
    }
  }

  bool unlockWithPin(String pin) {
    if (!lock.verify(pin)) return false;
    _unlock();
    return true;
  }

  Future<void> unlockWithBiometrics(String reason) async {
    if (await lock.authenticate(reason)) _unlock();
  }

  void _unlock() => state = (
    enabled: state.enabled,
    biometric: state.biometric,
    locked: false,
  );

  Future<void> setPin(String pin) async {
    await lock.setPin(pin);
    state = (enabled: true, biometric: lock.biometric, locked: false);
  }

  Future<void> disable() async {
    await lock.disable();
    state = (enabled: false, biometric: false, locked: false);
  }

  /// Turning fingerprint on asks for it once, so it is known to work.
  Future<void> setBiometric(bool on, String reason) async {
    if (on && !await lock.authenticate(reason)) return;
    await lock.setBiometric(on);
    state = (enabled: state.enabled, biometric: on, locked: false);
  }
}

final lockProvider = NotifierProvider<LockNotifier, LockState>(
  LockNotifier.new,
);
