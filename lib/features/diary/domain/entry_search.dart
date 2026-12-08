import 'package:journi/features/diary/domain/diary_entry.dart';

typedef SearchHit = ({DiaryEntry entry, String snippet, int start, int length});

/// An entry with its text flattened to one line and lowercased.
typedef SearchableEntry = ({DiaryEntry entry, String text, String lower});

const _contextBefore = 30;
const _snippetLength = 140;

/// Flattening and lowercasing is nearly all of a search's cost, so it runs
/// once per set of entries rather than on every keystroke.
List<SearchableEntry> prepareForSearch(List<DiaryEntry> entries) => [
  for (final entry in entries) _prepare(entry),
];

SearchableEntry _prepare(DiaryEntry entry) {
  final text = entry.text.replaceAll(RegExp(r'\s+'), ' ').trim();
  final lower = text.toLowerCase();
  // A few letters change length when lowercased; match positions would
  // then point into the wrong text, so show the lowercased text instead.
  return (
    entry: entry,
    text: lower.length == text.length ? text : lower,
    lower: lower,
  );
}

/// Entries containing [query], newest first, each with a one-line snippet
/// around the first match. Case-insensitive in any alphabet, which SQLite's
/// LIKE is not for Cyrillic.
List<SearchHit> searchEntries(List<SearchableEntry> entries, String query) {
  final needle = query.trim().toLowerCase();
  if (needle.isEmpty) return const [];

  final hits = <SearchHit>[];
  for (final (:entry, :text, :lower) in entries) {
    final index = lower.indexOf(needle);
    if (index < 0) continue;

    var from = index <= _contextBefore ? 0 : index - _contextBefore;
    if (from > 0) {
      final wordStart = text.indexOf(' ', from);
      if (wordStart >= 0 && wordStart < index) from = wordStart + 1;
    }
    final to = (from + _snippetLength).clamp(
      index + needle.length,
      text.length,
    );
    final prefix = from > 0 ? '…' : '';
    final suffix = to < text.length ? '…' : '';
    hits.add((
      entry: entry,
      snippet: '$prefix${text.substring(from, to)}$suffix',
      start: prefix.length + index - from,
      length: needle.length,
    ));
  }
  hits.sort((a, b) => b.entry.date.compareTo(a.entry.date));
  return hits;
}
