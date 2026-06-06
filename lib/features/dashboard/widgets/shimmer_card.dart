import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/theme/app_colors.dart';

class ShimmerCard extends StatelessWidget {
  const ShimmerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFE9EDF2),
      highlightColor: const Color(0xFFF5F7FA),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _ShimmerBox(width: 48, height: 48, radius: 12),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ShimmerBox(width: double.infinity, height: 14, radius: 6),
                      const SizedBox(height: 6),
                      _ShimmerBox(width: 120, height: 12, radius: 6),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _ShimmerBox(width: 160, height: 12, radius: 6),
            const SizedBox(height: 8),
            Row(
              children: [
                _ShimmerBox(width: 60, height: 22, radius: 6),
                const SizedBox(width: 8),
                _ShimmerBox(width: 80, height: 22, radius: 6),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _ShimmerBox(width: 70, height: 11, radius: 5),
                const Spacer(),
                _ShimmerBox(width: 24, height: 24, radius: 6),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final double radius;

  const _ShimmerBox({
    required this.width,
    required this.height,
    required this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
