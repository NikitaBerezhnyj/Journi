import 'dart:async';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kolo_app/kolo_app.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:journi/features/diary/domain/diary_entry.dart';
import 'package:journi/features/diary/providers/diary_provider.dart';
import 'package:journi/features/lock/providers/lock_provider.dart';
import 'package:journi/core/analytics/analytics_service.dart';
import 'package:journi/core/utils/format.dart';
import 'package:journi/features/diary/domain/diary_prompt_generator.dart';

enum _SaveStatus { idle, saving, saved, failed }

class DiaryEntryScreen extends ConsumerStatefulWidget {
  final DateTime date;

  const DiaryEntryScreen({super.key, required this.date});

  @override
  ConsumerState<DiaryEntryScreen> createState() => _DiaryEntryScreenState();
}

class _DiaryEntryScreenState extends ConsumerState<DiaryEntryScreen> {
  late final TextEditingController _controller;
  late final ProviderSubscription<AsyncValue<DiaryEntry?>> _entrySubscription;
  Timer? _debounce;
  Timer? _savedTimer;
  _SaveStatus _saveStatus = _SaveStatus.idle;
  bool _initialized = false;
  bool _dirty = false;
  bool _exiting = false;
  bool _exitSaveFailed = false;
  String? _hint;
  late final FocusNode _focusNode;

  String _initialText = '';
  bool _startedLogged = false;

  bool get _isToday => DateUtils.isSameDay(widget.date, DateTime.now());

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _controller = TextEditingController();
    _entrySubscription = ref.listenManual(
      diaryEntryNotifierProvider(widget.date),
      (_, next) {
        if (_initialized || next.isLoading || !next.hasValue) return;
        _onEntryLoaded(next.value);
      },
      fireImmediately: true,
    );
  }

  @override
  void dispose() {
    _entrySubscription.close();
    _debounce?.cancel();
    _savedTimer?.cancel();
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onEntryLoaded(DiaryEntry? entry) {
    final text = entry?.text ?? '';
    _initialText = text;
    _controller.text = text;
    _controller.selection = TextSelection.collapsed(offset: text.length);
    setState(() => _initialized = true);
    _focusNode.requestFocus();
  }

  void _onTextChanged(String text) {
    if (!_startedLogged && _initialText.isEmpty && text.trim().isNotEmpty) {
      _startedLogged = true;
      AnalyticsService.logEntryStarted(isToday: _isToday);
    }

    _debounce?.cancel();
    _savedTimer?.cancel();

    if (!_dirty || _exitSaveFailed || _saveStatus != _SaveStatus.idle) {
      setState(() {
        _dirty = true;
        _exitSaveFailed = false;
        _saveStatus = _SaveStatus.idle;
      });
    }

    _debounce = Timer(const Duration(milliseconds: 700), () async {
      if (!mounted) return;

      final startedAt = DateTime.now();

      setState(() => _saveStatus = _SaveStatus.saving);

      try {
        await ref
            .read(diaryEntryNotifierProvider(widget.date).notifier)
            .save(text);
      } catch (e, st) {
        FirebaseCrashlytics.instance.recordError(e, st);
        if (mounted) setState(() => _saveStatus = _SaveStatus.failed);
        return;
      }

      const minSavingDuration = Duration(milliseconds: 250);

      final elapsed = DateTime.now().difference(startedAt);

      if (elapsed < minSavingDuration) {
        await Future.delayed(minSavingDuration - elapsed);
      }

      if (!mounted) return;

      setState(() {
        _saveStatus = _SaveStatus.saved;
        if (_controller.text == text) _dirty = false;
      });

      _savedTimer = Timer(const Duration(seconds: 1), () {
        if (mounted) {
          setState(() => _saveStatus = _SaveStatus.idle);
        }
      });
    });
  }

  void _logExit() {
    final finalText = _controller.text;
    final trimmedFinal = finalText.trim();
    final hadPreviousText = _initialText.trim().isNotEmpty;

    if (trimmedFinal.isEmpty) {
      if (hadPreviousText || _startedLogged) {
        AnalyticsService.logEntryAbandoned(
          isToday: _isToday,
          hadPreviousText: hadPreviousText,
        );
      }
    } else if (trimmedFinal != _initialText.trim()) {
      AnalyticsService.logEntrySaved(
        finalLength: finalText.length,
        isToday: _isToday,
        isEdit: hadPreviousText,
      );
    }
  }

  Future<void> _saveAndExit() async {
    if (_exiting) return;
    _exiting = true;
    _debounce?.cancel();
    _savedTimer?.cancel();

    try {
      await ref
          .read(diaryEntryNotifierProvider(widget.date).notifier)
          .save(_controller.text);
    } catch (e, st) {
      FirebaseCrashlytics.instance.recordError(e, st);
      _exiting = false;
      if (mounted) {
        setState(() {
          _exitSaveFailed = true;
          _saveStatus = _SaveStatus.failed;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.exitSaveError)),
        );
      }
      return;
    }

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final entryAsync = ref.watch(diaryEntryNotifierProvider(widget.date));
    final side = koloSidePadding(MediaQuery.sizeOf(context).width);
    final loadFailed =
        !_initialized && entryAsync.hasError && !entryAsync.isLoading;

    // Popping freely once everything is saved keeps the predictive-back
    // preview; only unsaved text holds the route until it is written.
    return PopScope(
      canPop: !_dirty || _exitSaveFailed,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          _logExit();
        } else if (!ref.read(lockProvider).locked) {
          _saveAndExit();
        }
      },
      child: Scaffold(
        appBar: KoloAppBar(
          title: formatFullDate(widget.date, t),
          actions: [Center(child: _buildSaveStatus(cs, theme, t))],
        ),
        body: SafeArea(
          child: loadFailed
              ? KoloErrorState(
                  message: t.loadEntryError,
                  onRetry: () =>
                      ref.invalidate(diaryEntryNotifierProvider(widget.date)),
                )
              : Padding(
                  padding: EdgeInsets.fromLTRB(
                    side,
                    KoloSpace.sm,
                    side,
                    KoloSpace.md,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(KoloSpace.lg, KoloSpace.lg, KoloSpace.lg, 0),
                            child: Stack(
                              children: [
                                TextField(
                                  focusNode: _focusNode,
                                  controller: _controller,
                                  onChanged: _onTextChanged,
                                  readOnly: !_initialized,
                                  maxLines: null,
                                  expands: true,
                                  textCapitalization:
                                      TextCapitalization.sentences,
                                  textAlignVertical: TextAlignVertical.top,
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    height: 1.6,
                                    color: cs.onSurface,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: _hint ??=
                                        DiaryPromptGenerator.getRandom(t),
                                    hintStyle: TextStyle(
                                      color: cs.onSurfaceVariant,
                                    ),
                                    filled: false,
                                    border: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    contentPadding: const EdgeInsets.fromLTRB(
                                      0,
                                      0,
                                      0,
                                      20,
                                    ),
                                  ),
                                ),
                                if (!_initialized)
                                  const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildSaveStatus(ColorScheme cs, ThemeData theme, AppLocalizations t) {
    // A steady minimum keeps the title still as the status comes and goes;
    // the cap lets it grow with large text without crowding out the date.
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 125, maxWidth: 200),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) =>
            FadeTransition(opacity: animation, child: child),
        child: switch (_saveStatus) {
          _SaveStatus.saving => Row(
            key: const ValueKey('saving'),
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: cs.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: KoloSpace.sm),
              Flexible(
                child: Text(
                  t.saving,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          _SaveStatus.saved => Row(
            key: const ValueKey('saved'),
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                size: 16,
                color: cs.primary,
              ),
              const SizedBox(width: KoloSpace.sm),
              Flexible(
                child: Text(
                  t.saved,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(color: cs.primary),
                ),
              ),
            ],
          ),
          _SaveStatus.failed => Semantics(
            key: const ValueKey('failed'),
            liveRegion: true,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(Icons.error_outline_rounded, size: 16, color: cs.error),
                const SizedBox(width: KoloSpace.sm),
                Flexible(
                  child: Text(
                    t.notSaved,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(color: cs.error),
                  ),
                ),
              ],
            ),
          ),
          _SaveStatus.idle => const SizedBox.shrink(key: ValueKey('idle')),
        },
      ),
    );
  }
}
