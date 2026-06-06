import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../controllers/job_controller.dart';
import '../models/job_model.dart';

class JobListItem extends StatefulWidget {
  final JobModel job;
  final bool showDivider;
  final VoidCallback onTap;
  final VoidCallback onBookmarkToggle;

  const JobListItem({
    super.key,
    required this.job,
    required this.showDivider,
    required this.onTap,
    required this.onBookmarkToggle,
  });

  @override
  State<JobListItem> createState() => _JobListItemState();
}

class _JobListItemState extends State<JobListItem> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        color: _pressed
            ? AppColors.surfaceVariant.withValues(alpha: 0.5)
            : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Company avatar
                _CompanyLogoAvatar(
                  companyName: widget.job.companyName,
                  initials: widget.job.initials,
                ),
                const SizedBox(width: 14),
                // Job info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.job.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        widget.job.companyName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 13,
                            color: AppColors.textMuted,
                          ),
                          const SizedBox(width: 3),
                          Flexible(
                            child: Text(
                              widget.job.location,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                // Heart bookmark button
                _HeartButton(
                  slug: widget.job.slug,
                  onToggle: widget.onBookmarkToggle,
                ),
              ],
            ),
            if (widget.showDivider) ...[
              const SizedBox(height: 0),
              const Divider(
                height: 1,
                thickness: 1,
                color: AppColors.border,
                indent: 72,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ─── Company Logo Avatar ──────────────────────────────────────────────────────

class _CompanyLogoAvatar extends StatelessWidget {
  final String companyName;
  final String initials;

  const _CompanyLogoAvatar({
    required this.companyName,
    required this.initials,
  });

  @override
  Widget build(BuildContext context) {
    final seed = companyName.hashCode;
    final pairs = [
      (const Color(0xFFEFF6FF), const Color(0xFF2563EB)),
      (const Color(0xFFF0FDF4), const Color(0xFF16A34A)),
      (const Color(0xFFFAF5FF), const Color(0xFF7C3AED)),
      (const Color(0xFFFFF7ED), const Color(0xFFEA580C)),
      (const Color(0xFFFFF1F2), const Color(0xFFE11D48)),
      (const Color(0xFFECFEFF), const Color(0xFF0891B2)),
      (const Color(0xFFF0FFF4), const Color(0xFF059669)),
    ];
    final (bg, fg) = pairs[seed.abs() % pairs.length];

    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: fg,
          ),
        ),
      ),
    );
  }
}

// ─── Heart Bookmark Button ────────────────────────────────────────────────────

class _HeartButton extends StatefulWidget {
  final String slug;
  final VoidCallback onToggle;

  const _HeartButton({required this.slug, required this.onToggle});

  @override
  State<_HeartButton> createState() => _HeartButtonState();
}

class _HeartButtonState extends State<_HeartButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;
  final JobController _jobCtrl = Get.find<JobController>();

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scale = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.35), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.35, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _handleTap() {
    _ctrl.forward(from: 0);
    widget.onToggle();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isBookmarked = _jobCtrl.bookmarkedSlugs.contains(widget.slug);
      return GestureDetector(
        onTap: _handleTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: ScaleTransition(
            scale: _scale,
            child: Icon(
              isBookmarked
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              size: 22,
              color: isBookmarked ? AppColors.danger : AppColors.textMuted,
            ),
          ),
        ),
      );
    });
  }
}
