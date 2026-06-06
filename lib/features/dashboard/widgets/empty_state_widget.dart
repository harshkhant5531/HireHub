import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class EmptyStateWidget extends StatelessWidget {
  final bool isSearching;
  final bool isBookmarkFilter;

  const EmptyStateWidget({
    super.key,
    this.isSearching = false,
    this.isBookmarkFilter = false,
  });

  @override
  Widget build(BuildContext context) {
    final icon = isBookmarkFilter
        ? Icons.bookmark_outline_rounded
        : isSearching
            ? Icons.search_off_rounded
            : Icons.work_outline_rounded;

    final title = isBookmarkFilter
        ? 'No Saved Jobs'
        : isSearching
            ? 'No Results Found'
            : 'No Jobs Available';

    final subtitle = isBookmarkFilter
        ? 'Bookmark jobs you like and they\'ll appear here.'
        : isSearching
            ? 'Try a different keyword or location.'
            : 'Check back soon for new openings.';

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: AppColors.brandLight,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 40, color: AppColors.brand),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                fontFamily: 'Inter',
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
