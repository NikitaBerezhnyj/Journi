import 'package:flutter_test/flutter_test.dart';
import 'package:journi/features/diary/domain/diary_entry.dart';
import 'package:journi/features/backup/data/backup_format.dart';

void main() {
  test('a backup reads back the entries and frozen days it was made from', () {
    final updated = DateTime(2026, 12, 1, 21, 30);
    final json = diaryAsBackup(
      [
        DiaryEntry(
          id: 7,
          date: DateTime(2026, 12, 1),
          text: 'First day.\n\nTwo paragraphs.',
          updatedAt: updated,
        ),
      ],
      {'2026-11-30'},
    );

    final backup = parseBackup(json);

    expect(backup.entries, hasLength(1));
    expect(backup.entries.single.date, DateTime(2026, 12, 1));
    expect(backup.entries.single.text, 'First day.\n\nTwo paragraphs.');
    expect(backup.entries.single.updatedAt, updated);
    expect(backup.frozenDays, {'2026-11-30'});
  });

  test('anything that is not a Journi backup is refused', () {
    for (final input in [
      'Tuesday, December 1, 2026\n\nFirst day.',
      '{"entries": []}',
      '{"format": "journi-backup", "version": 2, "entries": []}',
      '{"format": "journi-backup", "version": 1, "entries": [{"date": 3}]}',
    ]) {
      expect(() => parseBackup(input), throwsFormatException, reason: input);
    }
  });

  group('merging an imported day', () {
    test('fills a day with no entry', () {
      expect(mergedText(null, 'New.'), 'New.');
      expect(mergedText('  ', 'New.'), 'New.');
    });

    test('keeps both texts when they differ', () {
      expect(mergedText('Mine.\n', 'Theirs.'), 'Mine.\n\nTheirs.');
    });

    test('changes nothing when the text is already there', () {
      expect(mergedText('Same.', 'Same.\n'), isNull);
      expect(mergedText('Mine.\n\nTheirs.', 'Theirs.'), isNull);
      expect(mergedText('Mine.', '  '), isNull);
    });
  });
}
