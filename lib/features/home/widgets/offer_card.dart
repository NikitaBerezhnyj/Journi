import 'package:journi/features/diary/providers/diary_repository_provider.dart';
import 'package:kolo_app/kolo_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:journi/features/lock/providers/lock_provider.dart';
import 'package:journi/features/backup/widgets/import_diary.dart';
import 'package:journi/features/home/providers/offer_provider.dart';
import 'package:journi/features/reminders/providers/reminder_provider.dart';
import 'package:journi/features/lock/screens/pin_setup_screen.dart';
import 'package:journi/features/backup/data/export_service.dart';
import 'package:journi/features/streak/providers/freeze_service_provider.dart';

/// One [Offer] under home's chart. Doing it or declining it answers it for
/// good; leaving it alone keeps it there.
class OfferCard extends ConsumerStatefulWidget {
  final Offer offer;

  const OfferCard({super.key, required this.offer});

  @override
  ConsumerState<OfferCard> createState() => _OfferCardState();
}

class _OfferCardState extends ConsumerState<OfferCard> {
  bool _askFingerprint = false;

  OfferNotifier get _offers => ref.read(offerProvider.notifier);

  void _say(String message) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(message)));

  Future<void> _decline() async {
    final t = AppLocalizations.of(context)!;
    final message = _askFingerprint ? t.lockOfferDone : t.offerInSettings;
    await _offers.decline(widget.offer);
    if (mounted) _say(message);
  }

  Future<void> _acceptReminder() async {
    final t = AppLocalizations.of(context)!;
    final time = MaterialLocalizations.of(
      context,
    ).formatTimeOfDay(ref.read(reminderProvider).time);
    final granted = await _offers.acceptReminder();
    if (mounted) {
      _say(granted ? t.reminderOfferSet(time) : t.notificationsBlocked);
    }
  }

  Future<void> _setPin() async {
    final t = AppLocalizations.of(context)!;
    final pin = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const PinSetupScreen()),
    );
    if (pin == null) return;
    final lock = ref.read(lockProvider.notifier);
    await lock.setPin(pin);
    if (await lock.lock.canUseBiometrics()) {
      if (mounted) setState(() => _askFingerprint = true);
      return;
    }
    await _offers.answer(Offer.lock);
    if (mounted) _say(t.lockOfferDone);
  }

  Future<void> _useFingerprint() async {
    final t = AppLocalizations.of(context)!;
    await ref
        .read(lockProvider.notifier)
        .setBiometric(true, t.lockBiometricReason);
    if (!ref.read(lockProvider).biometric) return;
    await _offers.answer(Offer.lock);
    if (mounted) _say(t.lockOfferDone);
  }

  Future<void> _restore() => importDiary(context, ref, confirm: false);

  Future<void> _saveCopy() async {
    final t = AppLocalizations.of(context)!;
    try {
      await shareDiary(
        ExportFormat.backup,
        entries: await ref.read(diaryRepositoryProvider).getAllEntries(),
        frozenDays: await ref.read(freezeServiceProvider).getFreezeUsedDates(),
        locale: t.localeName,
      );
      await _offers.answer(Offer.backup);
    } catch (_) {
      if (mounted) _say(t.exportFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final (icon, title, body, accept, onAccept) = switch (widget.offer) {
      Offer.restore => (
        Icons.file_open_rounded,
        t.restoreOfferTitle,
        t.restoreOfferBody,
        t.restoreOfferAccept,
        _restore,
      ),
      Offer.reminder => (
        Icons.notifications_none_rounded,
        t.reminderOfferTitle,
        t.reminderOfferBody,
        t.reminderOfferAccept,
        _acceptReminder,
      ),
      Offer.lock when _askFingerprint => (
        Icons.fingerprint_rounded,
        t.fingerprintOfferTitle,
        t.fingerprintOfferBody,
        t.useFingerprint,
        _useFingerprint,
      ),
      Offer.lock => (
        Icons.lock_outline_rounded,
        t.lockOfferTitle,
        t.lockOfferBody,
        t.lockOfferAccept,
        _setPin,
      ),
      Offer.backup => (
        Icons.share_rounded,
        t.backupOfferTitle,
        t.backupOfferBody,
        t.backupOfferAccept,
        _saveCopy,
      ),
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          KoloSpace.lg,
          KoloSpace.md,
          KoloSpace.lg,
          KoloSpace.md,
        ),
        child: AnimatedSize(
          duration: koloDuration(context, const Duration(milliseconds: 220)),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 22, color: cs.primary),
                  const SizedBox(width: KoloSpace.sm),
                  Expanded(
                    child: Text(title, style: theme.textTheme.titleMedium),
                  ),
                ],
              ),
              const SizedBox(height: KoloSpace.sm),
              Text(
                body,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
              if (widget.offer == Offer.reminder) ...[
                const SizedBox(height: KoloSpace.md),
                const _ReminderTimeChip(),
              ],
              const SizedBox(height: KoloSpace.md),
              OverflowBar(
                alignment: MainAxisAlignment.end,
                overflowAlignment: OverflowBarAlignment.end,
                overflowDirection: VerticalDirection.up,
                spacing: KoloSpace.sm,
                children: [
                  TextButton(onPressed: _decline, child: Text(t.offerDecline)),
                  FilledButton.tonal(onPressed: onAccept, child: Text(accept)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReminderTimeChip extends ConsumerWidget {
  const _ReminderTimeChip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final time = ref.watch(reminderProvider).time;
    return ActionChip(
      avatar: const Icon(Icons.schedule_rounded, size: 18),
      label: Text(
        MaterialLocalizations.of(context).formatTimeOfDay(time),
        style: const TextStyle(fontFeatures: [FontFeature.tabularFigures()]),
      ),
      tooltip: AppLocalizations.of(context)!.reminderTime,
      onPressed: () async {
        final picked = await showTimePicker(
          context: context,
          initialTime: time,
        );
        if (picked != null) {
          await ref.read(reminderProvider.notifier).setTime(picked);
        }
      },
    );
  }
}
