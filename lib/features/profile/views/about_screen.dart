import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/profile_sub_screen.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileSubScreen(
      title: 'About HireHub',
      child: Column(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.brand, AppColors.brandDark],
              ),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: AppColors.brand.withValues(alpha: 0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(
              Icons.work_outline_rounded,
              size: 40,
              color: AppColors.textInverse,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'HireHub',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Version 1.0.0',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'HireHub helps you discover and apply to jobs from top companies around the world. Search, save, and apply — all in one place.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              height: 1.6,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 32),
          const Align(
            alignment: Alignment.centerLeft,
            child: ProfileSectionTitle(title: 'FEATURES'),
          ),
          const ProfileInfoCard(
            icon: Icons.search_rounded,
            iconColor: AppColors.brand,
            iconBg: AppColors.brandLight,
            title: 'Smart Job Search',
            body: 'Search and filter jobs by type, location, and keywords.',
          ),
          const SizedBox(height: 10),
          const ProfileInfoCard(
            icon: Icons.bookmark_rounded,
            iconColor: AppColors.tagOrangeFg,
            iconBg: AppColors.tagOrange,
            title: 'Save Favorites',
            body: 'Bookmark jobs you like and revisit them anytime.',
          ),
          const SizedBox(height: 10),
          const ProfileInfoCard(
            icon: Icons.rocket_launch_outlined,
            iconColor: AppColors.tagGreenFg,
            iconBg: AppColors.tagGreen,
            title: 'Quick Apply',
            body: 'Apply directly to employer sites with one tap.',
          ),
          const SizedBox(height: 28),
          const Align(
            alignment: Alignment.centerLeft,
            child: ProfileSectionTitle(title: 'OUR MISSION'),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: const Text(
              'We believe everyone deserves access to meaningful career opportunities. HireHub makes job hunting simpler, faster, and more accessible for everyone.',
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 28),
          const Align(
            alignment: Alignment.centerLeft,
            child: ProfileSectionTitle(title: 'CREDITS'),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: const Column(
              children: [
                _CreditRow(label: 'Built with', value: 'Flutter'),
                SizedBox(height: 10),
                _CreditRow(label: 'Job data', value: 'RemoteOK API'),
                SizedBox(height: 10),
                _CreditRow(label: 'Made with', value: '❤️ for job seekers'),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Text(
            '© 2026 HireHub. All rights reserved.',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _CreditRow extends StatelessWidget {
  final String label;
  final String value;

  const _CreditRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textMuted,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
