import 'package:kolo_app/kolo_app.dart';
import 'package:flutter/material.dart';

class CalendarViewSkeleton extends StatelessWidget {
  const CalendarViewSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      children: List.generate(2, (_) => _MonthSkeleton()),
    );
  }
}

class _MonthSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        KoloSpace.md,
        KoloSpace.md,
        KoloSpace.md,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          KoloSkeleton(width: 120, height: 18, borderRadius: KoloRadius.mark),
          const SizedBox(height: KoloSpace.md),

          ...List.generate(
            5,
            (_) => Padding(
              padding: const EdgeInsets.only(bottom: KoloSpace.sm),
              child: Row(
                children: List.generate(7, (i) => i).map((i) {
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: KoloSpace.xs),
                      child: Center(
                        child: KoloSkeleton(
                          width: 40,
                          height: 40,
                          borderRadius: KoloRadius.container,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
