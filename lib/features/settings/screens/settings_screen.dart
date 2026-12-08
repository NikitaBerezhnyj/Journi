import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kolo_app/kolo_app.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:journi/features/diary/providers/diary_provider.dart';
import 'package:journi/features/streak/providers/freeze_provider.dart';
import 'package:journi/features/lock/providers/lock_provider.dart';
import 'package:journi/features/reminders/providers/reminder_provider.dart';
import 'package:journi/features/backup/data/backup_format.dart';
import 'package:journi/features/diary/data/diary_service.dart';
import 'package:journi/features/backup/data/export_service.dart';
import 'package:journi/features/streak/data/freeze_service.dart';
import 'package:journi/features/lock/screens/pin_setup_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => const KoloSettingsScreen(
    sections: [_RemindersCard(), _LockCard(), _DiaryCard()],
  );
}

class _RemindersCard extends ConsumerWidget {
  const _RemindersCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final reminders = ref.watch(reminderProvider);
    final notifier = ref.read(reminderProvider.notifier);

    return KoloSection(
      title: t.remindersLabel,
      children: [
        SwitchListTile(
          title: Text(t.reminderDaily),
          subtitle: Text(t.reminderDailyHint),
          value: reminders.enabled,
          onChanged: (on) async {
            final ok = await notifier.setEnabled(on);
            if (!ok && context.mounted) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(t.notificationsBlocked)));
            }
          },
        ),
        ListTile(
          enabled: reminders.enabled,
          title: Text(t.reminderTime),
          trailing: Text(
            MaterialLocalizations.of(context).formatTimeOfDay(reminders.time),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: reminders.enabled
                  ? Theme.of(context).colorScheme.primary
                  : null,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          onTap: () async {
            final picked = await showTimePicker(
              context: context,
              initialTime: reminders.time,
            );
            if (picked != null) await notifier.setTime(picked);
          },
        ),
      ],
    );
  }
}

class _LockCard extends ConsumerStatefulWidget {
  const _LockCard();

  @override
  ConsumerState<_LockCard> createState() => _LockCardState();
}

class _LockCardState extends ConsumerState<_LockCard> {
  late final Future<bool> _hasBiometrics = ref
      .read(lockProvider.notifier)
      .lock
      .canUseBiometrics();

  Future<void> _choosePin() async {
    final pin = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const PinSetupScreen()),
    );
    if (pin != null) await ref.read(lockProvider.notifier).setPin(pin);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final lock = ref.watch(lockProvider);
    final notifier = ref.read(lockProvider.notifier);

    return FutureBuilder<bool>(
      future: _hasBiometrics,
      builder: (context, snapshot) => KoloSection(
        title: t.privacyLabel,
        children: [
          SwitchListTile(
            title: Text(t.appLock),
            subtitle: Text(t.appLockHint),
            value: lock.enabled,
            onChanged: (on) => on ? _choosePin() : notifier.disable(),
          ),
          if (lock.enabled)
            ListTile(
              title: Text(t.changePin),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: _choosePin,
            ),
          if (lock.enabled && snapshot.data == true)
            SwitchListTile(
              secondary: const Icon(Icons.fingerprint_rounded),
              title: Text(t.unlockWithFingerprint),
              value: lock.biometric,
              onChanged: (on) =>
                  notifier.setBiometric(on, t.lockBiometricReason),
            ),
        ],
      ),
    );
  }
}

class _DiaryCard extends ConsumerWidget {
  const _DiaryCard();

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final t = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    void say(String text) =>
        messenger.showSnackBar(SnackBar(content: Text(text)));
    try {
      final entries = await ref.read(diaryServiceProvider).getAllEntries();
      if (entries.isEmpty) return say(t.exportEmpty);
      if (!context.mounted) return;
      final format = await _ExportFormatSheet.show(context);
      if (format == null) return;
      await shareDiary(
        format,
        entries: entries,
        frozenDays: await ref.read(freezeServiceProvider).getFreezeUsedDates(),
        locale: t.localeName,
      );
    } catch (_) {
      say(t.exportFailed);
    }
  }

  Future<void> _import(BuildContext context, WidgetRef ref) async {
    final t = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    void say(String text) =>
        messenger.showSnackBar(SnackBar(content: Text(text)));
    try {
      final picked = await FilePicker.pickFile();
      if (picked == null) return;
      final bytes = await picked.readAsBytes();
      final added = await ref
          .read(diaryServiceProvider)
          .importBackup(parseBackup(utf8.decode(bytes)));
      ref.invalidate(allEntriesProvider);
      ref.invalidate(freezeProvider);
      say(t.importDone(added));
    } on FormatException {
      say(t.importInvalid);
    } catch (_) {
      say(t.importFailed);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;

    return KoloSection(
      title: t.yourDiaryLabel,
      children: [
        ListTile(
          leading: const Icon(Icons.share_rounded),
          title: Text(t.exportDiary),
          subtitle: Text(t.exportDiaryHint),
          onTap: () => _export(context, ref),
        ),
        ListTile(
          leading: const Icon(Icons.file_open_rounded),
          title: Text(t.importDiary),
          subtitle: Text(t.importDiaryHint),
          onTap: () => _import(context, ref),
        ),
      ],
    );
  }
}

class _ExportFormatSheet extends StatelessWidget {
  const _ExportFormatSheet();

  static Future<ExportFormat?> show(BuildContext context) =>
      showModalBottomSheet<ExportFormat>(
        context: context,
        builder: (_) => const _ExportFormatSheet(),
      );

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    Widget option(
      ExportFormat format,
      IconData icon,
      String title,
      String hint,
    ) => ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24),
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(hint),
      onTap: () => Navigator.pop(context, format),
    );

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(
                t.exportFormatTitle,
                style: theme.textTheme.titleLarge,
              ),
            ),
            option(
              ExportFormat.backup,
              Icons.settings_backup_restore_rounded,
              t.exportBackup,
              t.exportBackupHint,
            ),
            option(
              ExportFormat.markdown,
              Icons.tag_rounded,
              t.exportMarkdown,
              t.exportMarkdownHint,
            ),
            option(
              ExportFormat.text,
              Icons.notes_rounded,
              t.exportText,
              t.exportTextHint,
            ),
          ],
        ),
      ),
    );
  }
}
