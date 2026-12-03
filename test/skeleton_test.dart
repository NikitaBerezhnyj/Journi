import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:journi/widgets/core/skeleton_widget.dart';

void main() {
  Future<void> pumpSkeleton(WidgetTester tester, {required bool reduce}) =>
      tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(disableAnimations: reduce),
          child: const SkeletonBox(width: 40, height: 40),
        ),
      );

  testWidgets('pulses while animations are on', (tester) async {
    await pumpSkeleton(tester, reduce: false);
    expect(tester.hasRunningAnimations, isTrue);
  });

  testWidgets('holds still when animations are disabled', (tester) async {
    await pumpSkeleton(tester, reduce: true);
    expect(tester.hasRunningAnimations, isFalse);
  });
}
