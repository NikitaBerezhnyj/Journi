import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:journi/services/database_service.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// Runs the app's real schema on a throwaway SQLite file. Each test starts
/// with empty tables; the folder is deleted when the test file finishes.
void useFakeDatabase() {
  late Directory dir;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    dir = await Directory.systemTemp.createTemp('journi_test_db_');
    await databaseFactory.setDatabasesPath(dir.path);
  });

  setUp(() async {
    final db = await DatabaseService.instance.database;
    await db.delete('diary_entries');
    await db.delete('freeze_days');
  });

  tearDownAll(() async {
    await (await DatabaseService.instance.database).close();
    await dir.delete(recursive: true);
  });
}
