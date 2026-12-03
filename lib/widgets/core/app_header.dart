import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showBackButton;
  final bool showSettingsButton;
  final VoidCallback? onSettings;
  final Widget? action;

  const AppHeader({
    super.key,
    this.title,
    this.showBackButton = false,
    this.showSettingsButton = false,
    this.onSettings,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final titleText = Text(title ?? 'Journi', overflow: TextOverflow.ellipsis);

    return AppBar(
      automaticallyImplyLeading: false,
      leading: showBackButton ? const BackButton() : null,
      title: showBackButton
          ? titleText
          : Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/icon.png',
                    width: 32,
                    height: 32,
                    excludeFromSemantics: true,
                  ),
                ),
                const SizedBox(width: 12),
                Flexible(child: titleText),
              ],
            ),
      actions: [
        if (showSettingsButton && action != null) action!,
        if (showSettingsButton)
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            tooltip: AppLocalizations.of(context)!.settingsTitle,
            onPressed: onSettings,
          ),
        if (!showSettingsButton && action != null)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Center(child: action!),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
