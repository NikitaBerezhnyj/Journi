import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:journi/providers/app_lifecycle_provider.dart';
import 'package:journi/providers/shared_prefs_provider.dart';
import 'package:journi/services/notification_service.dart';
import 'package:journi/screens/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import './providers/locale_provider.dart';
import './providers/lock_provider.dart';
import './screens/lock_screen.dart';
import './providers/theme_provider.dart';
import './theme/app_theme.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  final prefs = await SharedPreferences.getInstance();

  NotificationService.init();

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  runApp(
    ProviderScope(
      // Riverpod 3 retries failed providers by default; the screens offer
      // their own retry and should show the error at once.
      retry: (_, _) => null,
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
      child: const JourniApp(),
    ),
  );
}

class JourniApp extends ConsumerWidget {
  const JourniApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(appLifecycleProvider);

    final localeAsync = ref.watch(localeProvider);
    final themeAsync = ref.watch(themeProvider);

    final locked = ref.watch(lockProvider.select((s) => s.locked));
    final locale = localeAsync.value;
    final themeMode = themeAsync.value ?? ThemeMode.system;

    return MaterialApp(
      title: 'Journi',
      theme: appTheme(Brightness.light),
      darkTheme: appTheme(Brightness.dark),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: const [
        Locale('en'),
        Locale('uk'),
        Locale('es'),
        Locale('fr'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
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
