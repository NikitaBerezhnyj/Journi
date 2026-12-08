import 'dart:convert';

import 'package:journi/features/diary/domain/diary_entry.dart';
import 'package:journi/core/utils/date_utils.dart';

const _format = 'journi-backup';
const _version = 1;

typedef Backup = ({List<DiaryEntry> entries, Set<String> frozenDays});

/// The whole diary as JSON that Journi can import back: every entry and the
/// days a freeze covered, so a restored streak keeps its frozen days.
String diaryAsBackup(List<DiaryEntry> entries, Set<String> frozenDays) {
  final sorted = [...entries]..sort((a, b) => a.date.compareTo(b.date));
  return const JsonEncoder.withIndent('  ').convert({
    'format': _format,
    'version': _version,
    'entries': [
      for (final e in sorted)
        {
          'date': dateKey(e.date),
          'text': e.text,
          'updatedAt': e.updatedAt.toIso8601String(),
        },
    ],
    'frozenDays': frozenDays.toList()..sort(),
  });
}

/// Throws [FormatException] for anything but a backup this version can read.
Backup parseBackup(String source) {
  try {
    final json = jsonDecode(source) as Map<String, dynamic>;
    if (json['format'] != _format || (json['version'] as int) > _version) {
      throw const FormatException('Not a Journi backup');
    }
    return (
      entries: [
        for (final e in json['entries'] as List)
          DiaryEntry(
            date: DateTime.parse(e['date'] as String),
            text: e['text'] as String,
            updatedAt: DateTime.parse(e['updatedAt'] as String),
          ),
      ],
      frozenDays: {
        for (final d in json['frozenDays'] as List? ?? const []) d as String,
      },
    );
  } on FormatException {
    rethrow;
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
