import 'package:flutter/material.dart';
import '../core/skeleton_widget.dart';

class StreakViewSkeleton extends StatelessWidget {
  const StreakViewSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        children: [
          const SkeletonBox(width: 96, height: 88, radius: 16),
          const SizedBox(height: 10),
          const SkeletonBox(width: 110, height: 20, radius: 6),
          const SizedBox(height: 10),
          const SkeletonBox(width: 180, height: 16, radius: 6),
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
                          child: SkeletonBox(width: 36, height: 36, radius: 18),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  const SkeletonBox(width: 170, height: 16, radius: 6),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
