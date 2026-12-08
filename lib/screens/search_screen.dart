import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../providers/diary_provider.dart';
import '../theme/layout.dart';
import '../utils/date_utils.dart';
import '../utils/entry_search.dart';
import '../widgets/core/load_error.dart';
import 'diary_entry_screen.dart';

// Preparing a large diary takes long enough to stall the page transition,
// so it runs on another isolate.
final _searchableProvider = FutureProvider(
  (ref) async =>
      compute(prepareForSearch, await ref.watch(allEntriesProvider.future)),
);

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _open(DateTime date) async {
    ref.invalidate(diaryEntryNotifierProvider(date));
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DiaryEntryScreen(date: date)),
    );
    ref.invalidate(allEntriesProvider);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final entries = ref.watch(_searchableProvider);
    final query = _controller.text;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: TextField(
          controller: _controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          style: theme.textTheme.titleMedium,
          decoration: InputDecoration(
            hintText: t.searchHint,
            filled: false,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
          ),
          onChanged: (_) => setState(() {}),
        ),
        actions: [
          if (query.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close_rounded),
              tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
              onPressed: () => setState(_controller.clear),
            ),
        ],
      ),
      body: entries.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => LoadError(
          message: t.loadDiaryError,
          onRetry: () => ref.invalidate(allEntriesProvider),
        ),
        data: (all) {
          if (all.isEmpty) return _Message(t.searchNothingYet);
          if (query.trim().isEmpty) return _Message(t.searchStart);
          final hits = searchEntries(all, query);
          final side = 16 + centeringGutter(MediaQuery.sizeOf(context).width);
          if (hits.isEmpty) return _Message(t.searchNoResults(query.trim()));
          return ListView.separated(
            padding: EdgeInsets.fromLTRB(
              side,
              8,
              side,
              24 + MediaQuery.paddingOf(context).bottom,
            ),
            itemCount: hits.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, i) =>
                _HitTile(hit: hits[i], onTap: () => _open(hits[i].entry.date)),
          );
        },
      ),
    );
  }
}

class _HitTile extends StatelessWidget {
  final SearchHit hit;
  final VoidCallback onTap;

  const _HitTile({required this.hit, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final snippet = hit.snippet;
    final end = hit.start + hit.length;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                formatFullDate(hit.entry.date, t),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: cs.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: snippet.substring(0, hit.start)),
                    TextSpan(
                      text: snippet.substring(hit.start, end),
                      style: TextStyle(
                        backgroundColor: cs.secondaryContainer,
                        color: cs.onSecondaryContainer,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(text: snippet.substring(end)),
                  ],
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  final String text;

  const _Message(this.text);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_rounded,
              size: 40,
              color: theme.colorScheme.outline,
            ),
            const SizedBox(height: 12),
            Text(
              text,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
