import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../widgets/core/app_header.dart';
import '../widgets/lock/pin_pad.dart';

/// Asks for a new PIN twice and pops with it once both entries match.
class PinSetupScreen extends StatefulWidget {
  const PinSetupScreen({super.key});

  @override
  State<PinSetupScreen> createState() => _PinSetupScreenState();
}

class _PinSetupScreenState extends State<PinSetupScreen> {
  String? _first;
  bool _mismatch = false;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppHeader(title: t.appLock, showBackButton: true),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: PinPad(
            title: _first == null ? t.lockCreatePin : t.lockRepeatPin,
            message: _mismatch
                ? t.lockPinMismatch
                : _first == null
                ? t.lockForgetWarning
                : null,
            messageIsError: _mismatch,
            onComplete: (pin) {
              if (_first == null) {
                setState(() {
                  _first = pin;
                  _mismatch = false;
                });
              } else if (pin == _first) {
                Navigator.pop(context, pin);
              } else {
                setState(() {
                  _first = null;
                  _mismatch = true;
                });
              }
            },
          ),
        ),
      ),
    );
  }
}
