import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../providers/diary_provider.dart';
import '../providers/freeze_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/lock_provider.dart';
import '../providers/reminder_provider.dart';
import '../services/backup_format.dart';
import '../services/diary_service.dart';
import '../services/export_service.dart';
import '../services/freeze_service.dart';
import '../providers/theme_provider.dart';
import '../theme/app_theme.dart';
import '../theme/layout.dart';
import '../widgets/core/app_header.dart';
import 'pin_setup_screen.dart';

const _languages = {
  'en': 'English',
  'uk': 'Українська',
  'es': 'Español',
  'fr': 'Français',
};

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final selectedTheme =
        ref.watch(themeProvider).valueOrNull ?? ThemeMode.system;
    final languageCode = Localizations.localeOf(context).languageCode;
    final side = 16 + centeringGutter(MediaQuery.sizeOf(context).width);

    Widget section(String label) => Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 12),
      child: Text(
        label,
        style: theme.textTheme.titleSmall?.copyWith(
          color: cs.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );

    return Scaffold(
      appBar: AppHeader(title: t.settingsTitle, showBackButton: true),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          side,
          8,
          side,
          24 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          section(t.remindersLabel),
          const _RemindersCard(),
          const SizedBox(height: 24),
          section(t.privacyLabel),
          const _LockCard(),
          const SizedBox(height: 24),
          section(t.themeLabel),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (mode, label) in [
                (ThemeMode.system, t.systemThemeLabel),
                (ThemeMode.light, t.lightThemeLabel),
                (ThemeMode.dark, t.darkThemeLabel),
              ]) ...[
                if (mode != ThemeMode.system) const SizedBox(width: 12),
                Expanded(
                  child: _ThemeOption(
                    mode: mode,
                    label: label,
                    selected: mode == selectedTheme,
                    onTap: () =>
                        ref.read(themeProvider.notifier).setTheme(mode),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 24),
          section(t.languageLabel),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (final MapEntry(key: code, value: name)
                    in _languages.entries) ...[
                  if (code != _languages.keys.first)
                    const Divider(height: 1, indent: 16, endIndent: 16),
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    title: Text(name),
                    selected: code == languageCode,
                    trailing: code == languageCode
                        ? Icon(Icons.check_rounded, color: cs.primary)
                        : null,
                    onTap: () => ref
                        .read(localeProvider.notifier)
                        .setLocale(Locale(code)),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          section(t.yourDiaryLabel),
          const _DiaryCard(),
        ],
      ),
    );
  }
}

class _RemindersCard extends ConsumerWidget {
  const _RemindersCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final reminders = ref.watch(reminderProvider);
    final notifier = ref.read(reminderProvider.notifier);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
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
          const Divider(height: 1, indent: 16, endIndent: 16),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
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
      ),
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
    const padding = EdgeInsets.symmetric(horizontal: 20);
    const divider = Divider(height: 1, indent: 16, endIndent: 16);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          SwitchListTile(
            contentPadding: padding,
            title: Text(t.appLock),
            subtitle: Text(t.appLockHint),
            value: lock.enabled,
            onChanged: (on) => on ? _choosePin() : notifier.disable(),
          ),
          if (lock.enabled) ...[
            divider,
            ListTile(
              contentPadding: padding,
              title: Text(t.changePin),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: _choosePin,
            ),
            FutureBuilder<bool>(
              future: _hasBiometrics,
              builder: (context, snapshot) => snapshot.data != true
                  ? const SizedBox.shrink()
                  : Column(
                      children: [
                        divider,
                        SwitchListTile(
                          contentPadding: padding,
                          secondary: const Icon(Icons.fingerprint_rounded),
                          title: Text(t.unlockWithFingerprint),
                          value: lock.biometric,
                          onChanged: (on) =>
                              notifier.setBiometric(on, t.lockBiometricReason),
                        ),
                      ],
                    ),
            ),
          ],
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
      final picked = await FilePicker.pickFiles(withData: true);
      final bytes = picked?.files.single.bytes;
      if (bytes == null) return;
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
    const padding = EdgeInsets.symmetric(horizontal: 20);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          ListTile(
            contentPadding: padding,
            leading: const Icon(Icons.share_rounded),
            title: Text(t.exportDiary),
            subtitle: Text(t.exportDiaryHint),
            onTap: () => _export(context, ref),
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          ListTile(
            contentPadding: padding,
            leading: const Icon(Icons.file_open_rounded),
            title: Text(t.importDiary),
            subtitle: Text(t.importDiaryHint),
            onTap: () => _import(context, ref),
          ),
        ],
      ),
    );
  }
}

class _ExportFormatSheet extends StatelessWidget {
  const _ExportFormatSheet();

  static Future<ExportFormat?> show(BuildContext context) =>
      showModalBottomSheet<ExportFormat>(
        context: context,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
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
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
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

class _ThemeOption extends StatelessWidget {
  final ThemeMode mode;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.mode,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final preview = switch (mode) {
      ThemeMode.light => const _MiniScreen(Brightness.light),
      ThemeMode.dark => const _MiniScreen(Brightness.dark),
      ThemeMode.system => const Row(
        children: [
          Expanded(child: _MiniScreen(Brightness.light, half: true)),
          Expanded(child: _MiniScreen(Brightness.dark, half: true)),
        ],
      ),
    };

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            AnimatedContainer(
              duration: MediaQuery.disableAnimationsOf(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 150),
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: selected ? cs.primary : cs.outlineVariant,
                  width: selected ? 2.5 : 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(aspectRatio: 0.8, child: preview),
              ),
            ),
            const SizedBox(height: 8),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: selected ? cs.primary : cs.onSurface,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// A thumbnail of home in the given theme: count bar, chart card, button.
class _MiniScreen extends StatelessWidget {
  final Brightness brightness;
  final bool half;

  const _MiniScreen(this.brightness, {this.half = false});

  @override
  Widget build(BuildContext context) {
    final theme = appTheme(brightness);
    final cs = theme.colorScheme;

    return ColoredBox(
      color: theme.scaffoldBackgroundColor,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: half ? 16 : 28,
                height: 14,
                decoration: BoxDecoration(
                  color: cs.primary,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: theme.cardTheme.color,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Wrap(
                  spacing: 3,
                  runSpacing: 3,
                  children: [
                    for (var i = 0; i < (half ? 2 : 5); i++)
                      CircleAvatar(radius: 4, backgroundColor: cs.primary),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              height: 10,
              decoration: BoxDecoration(
                color: cs.primary,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
