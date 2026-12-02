import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../models/diary_entry.dart';

/// Every entry, oldest first, as plain text a person can read anywhere.
String diaryAsText(List<DiaryEntry> entries, String locale) {
  final format = DateFormat.yMMMMEEEEd(locale);
  final sorted = [...entries]..sort((a, b) => a.date.compareTo(b.date));
  return sorted
      .map((e) => '${format.format(e.date)}\n\n${e.text.trim()}\n')
      .join('\n\n');
}

Future<void> shareDiary(List<DiaryEntry> entries, String locale) async {
  final stamp = DateFormat('yyyy-MM-dd').format(DateTime.now());
  final name = 'journi-$stamp.txt';
  await SharePlus.instance.share(
    ShareParams(
      files: [
        XFile.fromData(
          utf8.encode(diaryAsText(entries, locale)),
          mimeType: 'text/plain',
          name: name,
        ),
      ],
      fileNameOverrides: [name],
    ),
  );
}
