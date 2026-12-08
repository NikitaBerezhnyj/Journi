import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kolo_app/kolo_app.dart';
import 'package:journi/l10n/app_localizations.dart';
import 'package:journi/app/app.dart';
import 'package:journi/features/lock/providers/lock_provider.dart';
import 'package:journi/features/lock/widgets/pin_pad.dart';

class LockScreen extends ConsumerStatefulWidget {
  /// The route hidden under the lock; Back must not pop it while locked.
  final ModalRoute<Object?>? coveredRoute;

  const LockScreen({super.key, this.coveredRoute});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  bool _wrong = false;
  final _blockBack = _BlockBack();
  ModalRoute<Object?>? _guarded;

  @override
  void initState() {
    super.initState();
    // On the first route Back is left alone, so it still leaves the app.
    final route = widget.coveredRoute;
    if (route != null && !route.isFirst) {
      _guarded = route..registerPopEntry(_blockBack);
    }
    if (ref.read(lockProvider).biometric) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _biometric());
    }
  }

  @override
  void dispose() {
    _guarded?.unregisterPopEntry(_blockBack);
    super.dispose();
  }

  void _biometric() {
    final t = AppLocalizations.of(context)!;
    ref.read(lockProvider.notifier).unlockWithBiometrics(t.lockBiometricReason);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final biometric = ref.watch(lockProvider.select((s) => s.biometric));

    return Material(
      color: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(KoloSpace.lg),
            child: Column(
              children: [
                const KoloMark(JourniApp.icon, filled: true),
                const SizedBox(height: KoloSpace.xl),
                PinPad(
                  title: t.lockEnterPin,
                  message: _wrong ? t.lockWrongPin : null,
                  messageIsError: true,
                  onBiometric: biometric ? _biometric : null,
                  onComplete: (pin) {
                    if (ref.read(lockProvider.notifier).unlockWithPin(pin)) {
                      return;
                    }
                    HapticFeedback.heavyImpact();
                    setState(() => _wrong = true);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BlockBack extends PopEntry<Object?> {
  @override
  final canPopNotifier = const AlwaysStoppedAnimation(false);
}
