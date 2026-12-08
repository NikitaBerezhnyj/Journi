import 'package:kolo_app/kolo_app.dart';
import 'package:flutter/material.dart';

class StreakViewSkeleton extends StatelessWidget {
  const StreakViewSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        children: [
          const KoloSkeleton(
            width: 96,
            height: 88,
            borderRadius: KoloRadius.inner,
          ),
          const SizedBox(height: 10),
          const KoloSkeleton(
            width: 110,
            height: 20,
            borderRadius: KoloRadius.mark,
          ),
          const SizedBox(height: 10),
          const KoloSkeleton(
            width: 180,
            height: 16,
            borderRadius: KoloRadius.mark,
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 16, 8, 16),
              child: Column(
                children: [
                  Row(
                    children: List.generate(
                      7,
                      (_) => const Expanded(
                        child: Center(
                          child: KoloSkeleton(
                            width: 36,
                            height: 36,
                            borderRadius: KoloRadius.container,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  const KoloSkeleton(
                    width: 170,
                    height: 16,
                    borderRadius: KoloRadius.mark,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
