import 'package:sqflite/sqflite.dart';
import 'package:journi/features/diary/domain/diary_entry.dart';
import 'package:journi/features/backup/data/backup_format.dart';
import 'package:journi/core/utils/date_utils.dart';

class DiaryRepository {
  DiaryRepository(this._db);

  final Future<Database> _db;

  Future<DiaryEntry?> getEntryByDate(DateTime date) async {
    final db = await _db;
    final rows = await db.query(
      'diary_entries',
      where: 'date = ?',
      whereArgs: [dateKey(date)],
    );
    return rows.isEmpty ? null : DiaryEntry.fromMap(rows.first);
  }

  Future<List<DiaryEntry>> getAllEntries() async {
    final db = await _db;
    final rows = await db.query('diary_entries', orderBy: 'date DESC');
    return rows.map(DiaryEntry.fromMap).toList();
  }

  Future<DiaryEntry> upsertEntry(DiaryEntry entry) async {
    final db = await _db;
    await db.insert(
      'diary_entries',
      entry.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    final saved = await getEntryByDate(entry.date);
    return saved!;
  }

  /// Adds a backup's entries and frozen days, merging days that already have
  /// writing. Returns how many days gained text.
  Future<int> importBackup(Backup backup) async {
    final db = await _db;
    return db.transaction((txn) async {
      var changed = 0;
      for (final entry in backup.entries) {
        final key = dateKey(entry.date);
        final rows = await txn.query(
          'diary_entries',
          where: 'date = ?',
          whereArgs: [key],
        );
        final existing = rows.isEmpty ? null : DiaryEntry.fromMap(rows.first);
        final text = mergedText(existing?.text, entry.text);
        if (text == null) continue;
        await txn.insert('diary_entries', {
          'date': key,
          'text': text,
          'updated_at': (existing == null ? entry.updatedAt : DateTime.now())
              .toIso8601String(),
        }, conflictAlgorithm: ConflictAlgorithm.replace);
        changed++;
      }
      for (final day in backup.frozenDays) {
        await txn.insert('freeze_days', {
          'date': day,
        }, conflictAlgorithm: ConflictAlgorithm.ignore);
      }
      return changed;
    });
  }

  Future<void> deleteEntry(int id) async {
    final db = await _db;
    await db.delete('diary_entries', where: 'id = ?', whereArgs: [id]);
  }
}
