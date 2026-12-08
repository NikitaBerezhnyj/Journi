import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:journi/core/providers/database_provider.dart';
import 'package:journi/features/streak/data/freeze_service.dart';
import 'package:kolo_app/kolo_app.dart';

final freezeServiceProvider = Provider<FreezeService>(
  (ref) =>
      FreezeService(ref.read(sharedPrefsProvider), ref.watch(databaseProvider)),
);
