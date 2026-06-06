import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/theme/app_colors.dart';


class ShimmerListItem extends StatelessWidget {
  const ShimmerListItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFEEF0F3),
      highlightColor: const Color(0xFFF8F9FB),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _Box(width: 52, height: 52, radius: 14),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Box(width: double.infinity, height: 14, radius: 6),
                      const SizedBox(height: 6),
                      _Box(width: 110, height: 12, radius: 5),
                      const SizedBox(height: 6),
                      _Box(width: 130, height: 11, radius: 5),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                _Box(width: 22, height: 22, radius: 11),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(height: 1, thickness: 1, color: AppColors.border, indent: 66),
          ],
        ),
      ),
    );
  }
}

class _Box extends StatelessWidget {
  final double width;
  final double height;
  final double radius;

  const _Box({required this.width, required this.height, required this.radius});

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
