import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:journi/features/backup/data/backup_format.dart';
import 'package:journi/features/diary/providers/diary_provider.dart';
import 'package:journi/features/diary/providers/diary_repository_provider.dart';
import 'package:journi/features/streak/providers/freeze_provider.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:kolo_app/kolo_app.dart';

/// Adds the entries of a backup file the user picks. [confirm] is false when
/// the user has just asked for exactly this, as on the empty home.
Future<void> importDiary(
  BuildContext context,
  WidgetRef ref, {
  bool confirm = true,
}) async {
  final t = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  void say(String text) =>
      messenger.showSnackBar(SnackBar(content: Text(text)));

  if (confirm) {
    final confirmed = await showKoloConfirm(
      context,
      title: t.importConfirmTitle,
      message: t.importConfirmContent,
      confirmLabel: t.importConfirmAction,
    );
    if (!confirmed) return;
  }

  try {
    final data = await journiBackup.pick();
    if (data == null) return;
    final added = await ref
        .read(diaryRepositoryProvider)
        .importBackup(readBackup(data));
    ref.invalidate(allEntriesProvider);
    ref.invalidate(freezeProvider);
    say(t.importDone(added));
  } on FormatException {
    say(t.importInvalid);
  } catch (_) {
    say(t.importFailed);
  }
}
