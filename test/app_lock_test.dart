import 'package:kolo_app/kolo_app.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journi/features/lock/providers/lock_provider.dart';
import 'package:journi/features/lock/data/app_lock.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SharedPreferences prefs;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  test(
    'a PIN is checked against its salted hash, never stored as is',
    () async {
      final lock = AppLock(prefs);
      expect(lock.enabled, isFalse);

      await lock.setPin('1234');
      expect(lock.enabled, isTrue);
      expect(lock.verify('1234'), isTrue);
      expect(lock.verify('4321'), isFalse);
      expect(prefs.getKeys().map(prefs.get), isNot(contains('1234')));

      await lock.disable();
      expect(lock.enabled, isFalse);
      expect(lock.verify('1234'), isFalse);
    },
  );

  test('the app starts locked and relocks only after a long absence', () async {
    await AppLock(prefs).setPin('2580');
    final container = ProviderContainer(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);
    final notifier = container.read(lockProvider.notifier);

    expect(container.read(lockProvider).locked, isTrue);
    expect(notifier.unlockWithPin('0000'), isFalse);
    expect(notifier.unlockWithPin('2580'), isTrue);
    expect(container.read(lockProvider).locked, isFalse);

    notifier.didChangeAppLifecycleState(AppLifecycleState.paused);
    notifier.didChangeAppLifecycleState(AppLifecycleState.resumed);
    expect(container.read(lockProvider).locked, isFalse);
  });
}
