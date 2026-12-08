import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../theme/ice_colors.dart';

class FreezeInfoBottomSheet extends StatelessWidget {
  final int freezesAvailable;
  final int daysWrittenAfterFreeze;
  final int daysToRestore;

  const FreezeInfoBottomSheet({
    super.key,
    required this.freezesAvailable,
    required this.daysWrittenAfterFreeze,
    required this.daysToRestore,
  });

  static void show(
    BuildContext context, {
    required int freezesAvailable,
    required int daysWrittenAfterFreeze,
    required int daysToRestore,
  }) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => FreezeInfoBottomSheet(
        freezesAvailable: freezesAvailable,
        daysWrittenAfterFreeze: daysWrittenAfterFreeze,
        daysToRestore: daysToRestore,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final t = AppLocalizations.of(context)!;
    final daysLeft = daysToRestore - daysWrittenAfterFreeze;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.ac_unit_rounded, color: context.ice.ink, size: 28),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  t.freezeTitle,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          _StatusRow(
            label: t.freezeAvailable,
            value: '$freezesAvailable ${t.freezeOutOf}',
            cs: cs,
            theme: theme,
          ),
          const SizedBox(height: 8),

          if (freezesAvailable < 2) ...[
            _StatusRow(
              label: t.freezeRestoreNextLabel,
              value: t.freezeDays(daysLeft),
              cs: cs,
              theme: theme,
            ),
            const SizedBox(height: 8),
          ],

          const SizedBox(height: 8),
          Divider(color: cs.outlineVariant.withValues(alpha: 0.4)),
          const SizedBox(height: 12),

          _InfoItem(
            icon: Icons.shield_outlined,
            text: t.freezeExplanation,
            cs: cs,
            theme: theme,
          ),
          const SizedBox(height: 10),
          _InfoItem(
            icon: Icons.replay_rounded,
            text: t.freezeRestoreExplanation(daysToRestore),
            cs: cs,
            theme: theme,
          ),
          const SizedBox(height: 10),
          _InfoItem(
            icon: Icons.warning_amber_rounded,
            color: cs.error,
            text: t.freezeBreakWarning,
            cs: cs,
            theme: theme,
          ),
          const SizedBox(height: 48),
        ],
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  final String label;
  final String value;
  final ColorScheme cs;
  final ThemeData theme;

  const _StatusRow({
    required this.label,
    required this.value,
    required this.cs,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: 16,
        children: [
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final String text;
  final ColorScheme cs;
  final ThemeData theme;

  const _InfoItem({
    required this.icon,
    this.color,
    required this.text,
    required this.cs,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: color ?? cs.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
