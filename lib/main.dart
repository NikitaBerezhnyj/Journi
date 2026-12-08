import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:journi/core/time/app_lifecycle_provider.dart';
import 'package:journi/features/lock/providers/lock_provider.dart';
import 'package:journi/features/home/screens/home_screen.dart';
import 'package:journi/features/lock/screens/lock_screen.dart';
import 'package:journi/features/reminders/data/notification_service.dart';
import 'package:journi/features/streak/widgets/ice_colors.dart';
import 'package:kolo_app/kolo_app.dart';

import 'package:journi/firebase_options.dart';
import 'package:journi/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  NotificationService.init();

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  await runKoloApp(const JourniApp());
}

class JourniApp extends ConsumerWidget {
  const JourniApp({super.key});

  static const seed = Color(0xFF5C6BC0);
  static const icon = Icons.auto_stories_rounded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(appLifecycleProvider);
    ref.listen(localeProvider, (_, _) {
      NotificationService.rescheduleLocale(ref.read(sharedPrefsProvider));
    });

    final locked = ref.watch(lockProvider.select((s) => s.locked));

    return KoloApp(
      title: 'Journi',
      seed: seed,
      themeExtensions: (brightness) => [IceColors.of(brightness)],
      localizationsDelegates: const [AppLocalizations.delegate],
      // The app stays mounted under the lock, so an open entry keeps its text;
      // Offstage also hides it from screen readers.
      navigatorObservers: [_topRoute],
      builder: (context, child) => Stack(
        children: [
          Offstage(offstage: locked, child: child),
          if (locked) LockScreen(coveredRoute: _topRoute.route),
        ],
      ),
      home: const HomeScreen(),
    );
  }
}

final _topRoute = _TopRouteObserver();

class _TopRouteObserver extends NavigatorObserver {
  ModalRoute<Object?>? route;

  void _set(Route<dynamic>? r) => route = r is ModalRoute<Object?> ? r : null;

  @override
  void didPush(Route<dynamic> r, Route<dynamic>? previous) => _set(r);

  @override
  void didPop(Route<dynamic> r, Route<dynamic>? previous) => _set(previous);

  @override
  void didRemove(Route<dynamic> r, Route<dynamic>? previous) {
    if (r == route) _set(previous);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    if (oldRoute == route) _set(newRoute);
  }
}
