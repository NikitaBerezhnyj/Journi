import 'package:flutter_test/flutter_test.dart';
import 'package:journi/features/diary/domain/diary_entry.dart';
import 'package:journi/features/diary/domain/entry_search.dart';

DiaryEntry entry(int day, String text) => DiaryEntry(
  date: DateTime(2026, 12, day),
  text: text,
  updatedAt: DateTime(2026),
);

String match(SearchHit hit) =>
    hit.snippet.substring(hit.start, hit.start + hit.length);

void main() {
  final entries = [
    entry(1, 'Walked to the river with Olena.'),
    entry(3, 'Rain again. Stayed home and read.'),
    entry(2, 'Київ сьогодні в снігу. Олена принесла какао.'),
  ];

  test('an empty query finds nothing', () {
    expect(searchEntries(prepareForSearch(entries), '   '), isEmpty);
  });

  test('finds entries containing the words, newest first', () {
    final hits = searchEntries(prepareForSearch(entries), 'r');
    expect(hits.map((h) => h.entry.date.day), [3, 1]);
  });

  test('ignores case, also in Cyrillic', () {
    final hits = searchEntries(prepareForSearch(entries), 'ОЛЕНА');
    expect(hits.single.entry.date.day, 2);
    expect(match(hits.single), 'Олена');
  });

  test('the highlighted range is exactly the match', () {
    final hit = searchEntries(prepareForSearch(entries), 'river').single;
    expect(match(hit), 'river');
  });

  test('long entries get a snippet around the match with ellipses', () {
    final long = entry(
      5,
      '${'Morning coffee and emails. ' * 6}The concert was loud. ${'Late bus home. ' * 10}',
    );
    final hit = searchEntries(prepareForSearch([long]), 'concert').single;

    expect(hit.snippet, startsWith('…'));
    expect(hit.snippet, endsWith('…'));
    expect(hit.snippet.length, lessThan(long.text.length));
    expect(match(hit), 'concert');
  });

  test('line breaks become spaces so the snippet stays on one line', () {
    final hit = searchEntries(
      prepareForSearch([entry(6, 'First line\n\nsecond line')]),
      'second',
    ).single;
    expect(hit.snippet, 'First line second line');
    expect(match(hit), 'second');
  });

  test('no match, no result', () {
    expect(searchEntries(prepareForSearch(entries), 'volcano'), isEmpty);
  });
}
