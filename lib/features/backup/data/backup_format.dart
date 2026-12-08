import 'package:journi/features/diary/domain/diary_entry.dart';
import 'package:journi/core/utils/format.dart';
import 'package:kolo_backup/kolo_backup.dart';

const journiBackup = KoloBackup(format: 'journi-backup', version: 1);

typedef Backup = ({List<DiaryEntry> entries, Set<String> frozenDays});

/// The whole diary as Journi can import it back: every entry and the days a
/// freeze covered, so a restored streak keeps its frozen days.
Map<String, Object?> backupData(
  List<DiaryEntry> entries,
  Set<String> frozenDays,
) {
  final sorted = [...entries]..sort((a, b) => a.date.compareTo(b.date));
  return {
    'entries': [
      for (final e in sorted)
        {
          'date': dateKey(e.date),
          'text': e.text,
          'updatedAt': e.updatedAt.toIso8601String(),
        },
    ],
    'frozenDays': frozenDays.toList()..sort(),
  };
}

/// Throws [FormatException] when the data is not laid out like [backupData].
Backup readBackup(Map<String, dynamic> data) {
  try {
    return (
      entries: [
        for (final e in data['entries'] as List)
          DiaryEntry(
            date: DateTime.parse(e['date'] as String),
            text: e['text'] as String,
            updatedAt: DateTime.parse(e['updatedAt'] as String),
          ),
      ],
      frozenDays: {for (final d in data['frozenDays'] as List) d as String},
    );
  } catch (_) {
    throw const FormatException('Not a Journi backup');
  }
}

/// The text a day should hold after importing [incoming] into it, or null
/// when the day already has it. Different texts are both kept, so an import
/// never loses writing.
String? mergedText(String? existing, String incoming) {
  final add = incoming.trim();
  if (add.isEmpty) return null;
  if (existing == null || existing.trim().isEmpty) return add;
  if (existing.contains(add)) return null;
  return '${existing.trimRight()}\n\n$add';
}
