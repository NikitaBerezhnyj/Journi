import 'package:kolo_app/kolo_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:journi/l10n/app_localizations.dart';

const pinLength = 4;

class PinPad extends StatefulWidget {
  final String title;
  final String? message;
  final bool messageIsError;
  final ValueChanged<String> onComplete;
  final VoidCallback? onBiometric;

  const PinPad({
    super.key,
    required this.title,
    required this.onComplete,
    this.message,
    this.messageIsError = false,
    this.onBiometric,
  });

  @override
  State<PinPad> createState() => _PinPadState();
}

class _PinPadState extends State<PinPad> {
  String _pin = '';
  bool _awaitingVerdict = false;

  // A repeated wrong PIN leaves the message text unchanged, which a live
  // region would not announce again; announce every rejected attempt, and
  // the next step when a PIN is accepted and the title moves on.
  @override
  void didUpdateWidget(PinPad old) {
    super.didUpdateWidget(old);
    if (!_awaitingVerdict) return;
    _awaitingVerdict = false;
    final message = widget.message;
    if (widget.messageIsError && message != null) {
      _announce(message);
    } else if (widget.title != old.title) {
      _announce(widget.title);
    }
  }

  void _announce(String text) => SemanticsService.sendAnnouncement(
    View.of(context),
    text,
    Directionality.of(context),
  );

  void _type(String digit) {
    if (_pin.length >= pinLength) return;
    HapticFeedback.selectionClick();
    setState(() => _pin += digit);
    if (_pin.length < pinLength) return;
    final pin = _pin;
    // Let the last dot fill before the pad clears.
    Future.delayed(const Duration(milliseconds: 150), () {
      if (!mounted) return;
      setState(() => _pin = '');
      _awaitingVerdict = true;
      widget.onComplete(pin);
    });
  }

  void _erase() {
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final t = AppLocalizations.of(context)!;

    Widget key(String digit) => _Key(
      label: digit,
      onTap: () => _type(digit),
      child: Text(digit, style: theme.textTheme.headlineMedium),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.title,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: KoloSpace.sm),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 40),
          child: Text(
            widget.message ?? '',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: widget.messageIsError ? cs.error : cs.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: KoloSpace.md),
        Semantics(
          label: '${_pin.length} / $pinLength',
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < pinLength; i++)
                AnimatedContainer(
                  duration: koloDuration(
                    context,
                    const Duration(milliseconds: 120),
                  ),
                  margin: const EdgeInsets.symmetric(horizontal: KoloSpace.sm),
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i < _pin.length ? cs.primary : null,
                    border: Border.all(color: cs.primary, width: 2),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: KoloSpace.xl),
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.5,
          // A phone-width pad; on a tablet the keys would drift apart.
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              children: [
                for (final row in const [
                  ['1', '2', '3'],
                  ['4', '5', '6'],
                  ['7', '8', '9'],
                ])
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [for (final d in row) key(d)],
                  ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    widget.onBiometric == null
                        ? const SizedBox(width: _Key.size)
                        : _Key(
                            label: t.useFingerprint,
                            onTap: widget.onBiometric!,
                            child: Icon(
                              Icons.fingerprint_rounded,
                              size: 32,
                              color: cs.primary,
                            ),
                          ),
                    key('0'),
                    _Key(
                      label: MaterialLocalizations.of(
                        context,
                      ).deleteButtonTooltip,
                      onTap: _erase,
                      child: const Icon(Icons.backspace_rounded),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Key extends StatelessWidget {
  static const size = 76.0;

  final String label;
  final VoidCallback onTap;
  final Widget child;

  const _Key({required this.label, required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: KoloSpace.xs),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: size,
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
