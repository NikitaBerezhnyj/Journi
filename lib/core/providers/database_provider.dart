import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:journi/core/db/app_database.dart';
import 'package:sqflite/sqflite.dart';

final databaseProvider = Provider<Future<Database>>((ref) => openAppDatabase());
