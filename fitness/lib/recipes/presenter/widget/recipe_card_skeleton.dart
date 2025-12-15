import 'package:fitness/components/skeleton.dart';
import 'package:flutter/material.dart';

class RecipeCardSkeleton extends StatelessWidget {
  const RecipeCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF101317), // Dark card bg
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Skeleton(width: 60, height: 60, borderRadius: 12),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Skeleton(width: 120, height: 16),
                SizedBox(height: 8),
                Skeleton(width: 80, height: 12),
              ],
            ),
          ),
          const SizedBox(width: 16),
          const Skeleton(width: 24, height: 24, borderRadius: 4),
        ],
      ),
    );
  }
}
