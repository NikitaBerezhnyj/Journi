import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:journi/features/diary/domain/diary_entry.dart';
import 'package:journi/features/backup/data/backup_format.dart';

enum ExportFormat {
  backup('json', 'application/json'),
  markdown('md', 'text/markdown'),
  text('txt', 'text/plain');

  const ExportFormat(this.extension, this.mimeType);

  final String extension;
  final String mimeType;
}

List<DiaryEntry> _oldestFirst(List<DiaryEntry> entries) =>
    [...entries]..sort((a, b) => a.date.compareTo(b.date));

/// Every entry, oldest first, as plain text a person can read anywhere.
String diaryAsText(List<DiaryEntry> entries, String locale) {
  final format = DateFormat.yMMMMEEEEd(locale);
  return _oldestFirst(
    entries,
  ).map((e) => '${format.format(e.date)}\n\n${e.text.trim()}\n').join('\n\n');
}

/// Every entry, oldest first, under a dated heading, for notes apps such as
/// Obsidian.
String diaryAsMarkdown(List<DiaryEntry> entries, String locale) {
  final format = DateFormat.yMMMMEEEEd(locale);
  final days = _oldestFirst(
    entries,
  ).map((e) => '## ${format.format(e.date)}\n\n${e.text.trim()}\n');
  return '# Journi\n\n${days.join('\n')}';
}

Future<void> shareDiary(
  ExportFormat format, {
  required List<DiaryEntry> entries,
  required Set<String> frozenDays,
  required String locale,
}) async {
  final content = switch (format) {
    ExportFormat.backup => diaryAsBackup(entries, frozenDays),
    ExportFormat.markdown => diaryAsMarkdown(entries, locale),
    ExportFormat.text => diaryAsText(entries, locale),
  };
  final stamp = DateFormat('yyyy-MM-dd').format(DateTime.now());
  final name = 'journi-$stamp.${format.extension}';
  await SharePlus.instance.share(
    ShareParams(
      files: [
        XFile.fromData(
          utf8.encode(content),
          mimeType: format.mimeType,
          name: name,
        ),
      ],
      fileNameOverrides: [name],
    ),
  );
}
