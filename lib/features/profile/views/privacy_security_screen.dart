import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/profile_sub_screen.dart';

class PrivacySecurityScreen extends StatefulWidget {
  const PrivacySecurityScreen({super.key});

  @override
  State<PrivacySecurityScreen> createState() => _PrivacySecurityScreenState();
}

class _PrivacySecurityScreenState extends State<PrivacySecurityScreen> {
  bool _profileVisible = true;
  bool _emailAlerts = true;
  bool _analytics = false;

  @override
  Widget build(BuildContext context) {
    return ProfileSubScreen(
      title: 'Privacy & Security',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ProfileInfoCard(
            icon: Icons.shield_outlined,
            iconColor: AppColors.brand,
            iconBg: AppColors.brandLight,
            title: 'Your data is protected',
            body:
                'HireHub uses industry-standard practices to keep your account and personal information secure.',
          ),
          const SizedBox(height: 28),
          const ProfileSectionTitle(title: 'PRIVACY SETTINGS'),
          ProfileSettingsGroup(
            children: [
              ProfileSwitchTile(
                icon: Icons.visibility_outlined,
                title: 'Public Profile',
                subtitle: 'Allow employers to view your profile',
                value: _profileVisible,
                onChanged: (v) => setState(() => _profileVisible = v),
              ),
              const ProfileSettingsDivider(),
              ProfileSwitchTile(
                icon: Icons.mail_outline_rounded,
                title: 'Email Alerts',
                subtitle: 'Receive job recommendations by email',
                value: _emailAlerts,
                onChanged: (v) => setState(() => _emailAlerts = v),
              ),
              const ProfileSettingsDivider(),
              ProfileSwitchTile(
                icon: Icons.analytics_outlined,
                title: 'Usage Analytics',
                subtitle: 'Help us improve HireHub with anonymous data',
                value: _analytics,
                onChanged: (v) => setState(() => _analytics = v),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const ProfileSectionTitle(title: 'SECURITY'),
          ProfileSettingsGroup(
            children: [
              ProfileActionTile(
                icon: Icons.lock_reset_rounded,
                title: 'Change Password',
                subtitle: 'Update your account password',
                onTap: () => _showComingSoon('Change Password'),
              ),
              const ProfileSettingsDivider(),
              ProfileActionTile(
                icon: Icons.phonelink_lock_rounded,
                title: 'Two-Factor Authentication',
                subtitle: 'Add an extra layer of security',
                onTap: () => _showComingSoon('Two-Factor Authentication'),
              ),
              const ProfileSettingsDivider(),
              ProfileActionTile(
                icon: Icons.devices_other_rounded,
                title: 'Active Sessions',
                subtitle: 'Manage devices logged into your account',
                onTap: () => _showComingSoon('Active Sessions'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const ProfileSectionTitle(title: 'DATA'),
          ProfileSettingsGroup(
            children: [
              ProfileActionTile(
                icon: Icons.download_outlined,
                title: 'Download My Data',
                subtitle: 'Get a copy of your HireHub data',
                onTap: () => _showComingSoon('Download My Data'),
              ),
              const ProfileSettingsDivider(),
              ProfileActionTile(
                icon: Icons.delete_outline_rounded,
                title: 'Delete Account',
                subtitle: 'Permanently remove your account and data',
                titleColor: AppColors.danger,
                onTap: () => _showComingSoon('Delete Account'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const ProfileSectionTitle(title: 'POLICIES'),
          const ProfileInfoCard(
            icon: Icons.policy_outlined,
            iconColor: AppColors.tagPurpleFg,
            iconBg: AppColors.tagPurple,
            title: 'Privacy Policy',
            body:
                'We collect only the information needed to provide job search services. We never sell your personal data to third parties.',
          ),
        ],
      ),
    );
  }

  void _showComingSoon(String feature) {
    Get.snackbar(
      feature,
      'This feature will be available in a future update.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.surface,
      colorText: AppColors.textPrimary,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      icon: const Icon(Icons.info_outline_rounded, color: AppColors.textSecondary),
    );
  }
}
