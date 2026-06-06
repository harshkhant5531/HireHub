import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../models/job_model.dart';

class JobCard extends StatefulWidget {
  final JobModel job;
  final bool isBookmarked;
  final VoidCallback onTap;
  final VoidCallback onBookmarkToggle;

  const JobCard({
    super.key,
    required this.job,
    required this.isBookmarked,
    required this.onTap,
    required this.onBookmarkToggle,
  });

  @override
  State<JobCard> createState() => _JobCardState();
}

class _JobCardState extends State<JobCard> with SingleTickerProviderStateMixin {
  late AnimationController _pressCtrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _pressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.97,
      upperBound: 1.0,
      value: 1.0,
    );
    _scaleAnim = _pressCtrl;
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  void _onTapDown(_) => _pressCtrl.reverse();
  void _onTapUp(_) => _pressCtrl.forward();
  void _onTapCancel() => _pressCtrl.forward();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border, width: 1),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadowLight,
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CardHeader(job: widget.job),
                const SizedBox(height: 12),
                _CardBody(job: widget.job),
                const SizedBox(height: 12),
                _CardFooter(
                  job: widget.job,
                  isBookmarked: widget.isBookmarked,
                  onBookmarkToggle: widget.onBookmarkToggle,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CardHeader extends StatelessWidget {
  final JobModel job;
  const _CardHeader({required this.job});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _CompanyAvatar(name: job.companyName, initials: job.initials),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                job.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  fontFamily: 'Inter',
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                job.companyName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.brand,
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CardBody extends StatelessWidget {
  final JobModel job;
  const _CardBody({required this.job});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: [
        _InfoPill(
          icon: Icons.location_on_outlined,
          label: job.location,
          color: AppColors.textSecondary,
        ),
        if (job.isRemote)
          _TagChip(label: 'Remote', bg: AppColors.tagGreen, fg: AppColors.tagGreenFg),
        if (job.jobType.isNotEmpty)
          _TagChip(
            label: job.jobType,
            bg: AppColors.tagBlue,
            fg: AppColors.tagBlueFg,
          ),
      ],
    );
  }
}

class _CardFooter extends StatelessWidget {
  final JobModel job;
  final bool isBookmarked;
  final VoidCallback onBookmarkToggle;

  const _CardFooter({
    required this.job,
    required this.isBookmarked,
    required this.onBookmarkToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.access_time_rounded,
          size: 13,
          color: AppColors.textMuted,
        ),
        const SizedBox(width: 4),
        Text(
          job.postedTimeAgo,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textMuted,
            fontFamily: 'Inter',
          ),
        ),
        const Spacer(),
        _BookmarkButton(
          isBookmarked: isBookmarked,
          onToggle: onBookmarkToggle,
        ),
      ],
    );
  }
}

class _CompanyAvatar extends StatelessWidget {
  final String name;
  final String initials;

  const _CompanyAvatar({required this.name, required this.initials});

  @override
  Widget build(BuildContext context) {
    final seed = name.hashCode;
    final avatarColors = [
      [const Color(0xFFEFF6FF), const Color(0xFF2563EB)],
      [const Color(0xFFF0FDF4), const Color(0xFF16A34A)],
      [const Color(0xFFFAF5FF), const Color(0xFF9333EA)],
      [const Color(0xFFFFF7ED), const Color(0xFFEA580C)],
      [const Color(0xFFFFF1F2), const Color(0xFFE11D48)],
    ];
    final picked = avatarColors[seed.abs() % avatarColors.length];

    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: picked[0],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: picked[1],
            fontFamily: 'Inter',
          ),
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _InfoPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: color),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const _TagChip({required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: fg,
          fontFamily: 'Inter',
        ),
      ),
    );
  }
}

class _BookmarkButton extends StatefulWidget {
  final bool isBookmarked;
  final VoidCallback onToggle;

  const _BookmarkButton({required this.isBookmarked, required this.onToggle});

  @override
  State<_BookmarkButton> createState() => _BookmarkButtonState();
}

class _BookmarkButtonState extends State<_BookmarkButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _bounce;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _bounce = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.3), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 50),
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
    return GestureDetector(
      onTap: _handleTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: ScaleTransition(
          scale: _bounce,
          child: Icon(
            widget.isBookmarked
                ? Icons.bookmark_rounded
                : Icons.bookmark_outline_rounded,
            size: 22,
            color: widget.isBookmarked ? AppColors.brand : AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}
