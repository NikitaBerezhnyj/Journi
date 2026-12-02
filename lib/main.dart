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
import 'package:journi/widgets/core/initial_screen.dart';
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
    final locale = localeAsync.valueOrNull;
    final themeMode = themeAsync.valueOrNull ?? ThemeMode.system;

    return MaterialApp(
      title: 'Journi',
      theme: buildAppTheme(Brightness.light),
      darkTheme: buildAppTheme(Brightness.dark),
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
      builder: (context, child) => Stack(
        children: [
          Offstage(offstage: locked, child: child),
          if (locked) const LockScreen(),
        ],
      ),
      home: const InitialScreen(),
    );
  }
}
