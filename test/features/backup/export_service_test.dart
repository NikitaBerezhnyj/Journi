import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:journi/features/diary/domain/diary_entry.dart';
import 'package:journi/features/backup/data/export_service.dart';

DiaryEntry entry(DateTime date, String text) =>
    DiaryEntry(id: 1, date: date, text: text, updatedAt: date);

void main() {
  setUpAll(() => initializeDateFormatting('en'));

  test('entries come out oldest first with a dated heading each', () {
    final text = diaryAsText([
      entry(DateTime(2026, 12, 2), 'Second day.  \n'),
      entry(DateTime(2026, 12, 1), 'First day.'),
    ], 'en');

    expect(
      text,
      'Tuesday, December 1, 2026\n\nFirst day.\n'
      '\n\n'
      'Wednesday, December 2, 2026\n\nSecond day.\n',
    );
  });

  test('markdown puts each day under its own heading', () {
    final text = diaryAsMarkdown([
      entry(DateTime(2026, 12, 2), 'Second day.'),
      entry(DateTime(2026, 12, 1), 'First day.'),
    ], 'en');

    expect(
      text,
      '# Journi\n\n'
      '## Tuesday, December 1, 2026\n\nFirst day.\n'
      '\n'
      '## Wednesday, December 2, 2026\n\nSecond day.\n',
    );
  });
}
