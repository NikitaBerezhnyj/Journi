import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:kolo_backup/kolo_backup.dart';
import 'package:journi/features/diary/domain/diary_entry.dart';
import 'package:journi/features/backup/data/backup_format.dart';

enum ExportFormat { backup, markdown, text }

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
}) {
  Future<void> asFile(String content, String extension, String mimeType) {
    final stamp = DateFormat('yyyy-MM-dd').format(DateTime.now());
    return koloShareFile(
      name: 'journi-$stamp.$extension',
      bytes: utf8.encode(content),
      mimeType: mimeType,
    );
  }

  return switch (format) {
    ExportFormat.backup => journiBackup.share(backupData(entries, frozenDays)),
    ExportFormat.markdown => asFile(
      diaryAsMarkdown(entries, locale),
      'md',
      'text/markdown',
    ),
    ExportFormat.text => asFile(
      diaryAsText(entries, locale),
      'txt',
      'text/plain',
    ),
  };
}
