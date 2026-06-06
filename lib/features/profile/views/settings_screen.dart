import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../dashboard/controllers/job_controller.dart';
import '../widgets/profile_sub_screen.dart';
import 'about_screen.dart';
import 'help_center_screen.dart';
import 'privacy_security_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _jobAlerts = true;
  bool _applicationUpdates = false;
  bool _darkMode = false;
  String _language = 'English';
  String _defaultFilter = 'All';

  @override
  Widget build(BuildContext context) {
    return ProfileSubScreen(
      title: 'Settings',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ProfileSectionTitle(title: 'NOTIFICATIONS'),
          ProfileSettingsGroup(
            children: [
              ProfileSwitchTile(
                icon: Icons.notifications_active_outlined,
                title: 'Push Notifications',
                subtitle: 'Receive alerts on your device',
                value: _pushNotifications,
                onChanged: (v) => setState(() => _pushNotifications = v),
              ),
              const ProfileSettingsDivider(),
              ProfileSwitchTile(
                icon: Icons.work_outline_rounded,
                title: 'Job Alerts',
                subtitle: 'Get notified about new matching jobs',
                value: _jobAlerts,
                onChanged: (v) => setState(() => _jobAlerts = v),
              ),
              const ProfileSettingsDivider(),
              ProfileSwitchTile(
                icon: Icons.update_rounded,
                title: 'Application Updates',
                subtitle: 'Status changes on your applications',
                value: _applicationUpdates,
                onChanged: (v) => setState(() => _applicationUpdates = v),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const ProfileSectionTitle(title: 'PREFERENCES'),
          ProfileSettingsGroup(
            children: [
              ProfileSwitchTile(
                icon: Icons.dark_mode_outlined,
                title: 'Dark Mode',
                subtitle: 'Switch to a darker color theme',
                value: _darkMode,
                onChanged: (v) {
                  setState(() => _darkMode = v);
                  _showSaved('Dark mode ${v ? 'enabled' : 'disabled'}');
                },
              ),
              const ProfileSettingsDivider(),
              ProfileActionTile(
                icon: Icons.language_rounded,
                title: 'Language',
                subtitle: 'App display language',
                trailing: _language,
                onTap: () => _showLanguagePicker(),
              ),
              const ProfileSettingsDivider(),
              ProfileActionTile(
                icon: Icons.filter_list_rounded,
                title: 'Default Job Filter',
                subtitle: 'Pre-selected filter on home screen',
                trailing: _defaultFilter == 'All' ? 'All Jobs' : _defaultFilter,
                onTap: () => _showFilterPicker(),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const ProfileSectionTitle(title: 'APP'),
          ProfileSettingsGroup(
            children: [
              ProfileActionTile(
                icon: Icons.cleaning_services_outlined,
                title: 'Clear Cache',
                subtitle: 'Free up storage used by the app',
                onTap: () {
                  Get.snackbar(
                    'Cache Cleared',
                    'Temporary data has been removed.',
                    snackPosition: SnackPosition.TOP,
                    backgroundColor: AppColors.surface,
                    colorText: AppColors.textPrimary,
                    margin: const EdgeInsets.all(16),
                    borderRadius: 12,
                    icon: const Icon(
                      Icons.check_circle_outline_rounded,
                      color: AppColors.success,
                    ),
                  );
                },
              ),
              const ProfileSettingsDivider(),
              ProfileActionTile(
                icon: Icons.history_rounded,
                title: 'Clear Search History',
                subtitle: 'Remove all recent job searches',
                onTap: () async {
                  await Get.find<JobController>().clearSearchHistory();
                  Get.snackbar(
                    'History Cleared',
                    'Your search history has been removed.',
                    snackPosition: SnackPosition.TOP,
                    backgroundColor: AppColors.surface,
                    colorText: AppColors.textPrimary,
                    margin: const EdgeInsets.all(16),
                    borderRadius: 12,
                    icon: const Icon(
                      Icons.check_circle_outline_rounded,
                      color: AppColors.success,
                    ),
                  );
                },
              ),
              const ProfileSettingsDivider(),
              const ProfileActionTile(
                icon: Icons.info_outline_rounded,
                title: 'App Version',
                subtitle: 'Current installed version',
                trailing: '1.0.0',
                onTap: _noop,
              ),
            ],
          ),
          const SizedBox(height: 24),
          const ProfileSectionTitle(title: 'MORE'),
          ProfileSettingsGroup(
            children: [
              ProfileActionTile(
                icon: Icons.lock_outline_rounded,
                title: 'Privacy & Security',
                subtitle: 'Manage your privacy and account security',
                onTap: () => Get.to(
                  () => const PrivacySecurityScreen(),
                  transition: Transition.cupertino,
                ),
              ),
              const ProfileSettingsDivider(),
              ProfileActionTile(
                icon: Icons.help_outline_rounded,
                title: 'Help Center',
                subtitle: 'FAQs and contact support',
                onTap: () => Get.to(
                  () => const HelpCenterScreen(),
                  transition: Transition.cupertino,
                ),
              ),
              const ProfileSettingsDivider(),
              ProfileActionTile(
                icon: Icons.work_outline_rounded,
                title: 'About HireHub',
                subtitle: 'App info, mission, and credits',
                onTap: () => Get.to(
                  () => const AboutScreen(),
                  transition: Transition.cupertino,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static void _noop() {}

  void _showSaved(String message) {
    Get.snackbar(
      'Settings Saved',
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.surface,
      colorText: AppColors.textPrimary,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
      icon: const Icon(Icons.check_circle_outline_rounded, color: AppColors.success),
    );
  }

  void _showLanguagePicker() {
    const languages = ['English', 'Spanish', 'French', 'German', 'Japanese'];
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Language',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            ...languages.map((lang) {
              final selected = _language == lang;
              return GestureDetector(
                onTap: () {
                  setState(() => _language = lang);
                  Get.back();
                  _showSaved('Language set to $lang');
                },
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.brandLight : AppColors.surfaceVariant,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selected ? AppColors.brand : AppColors.border,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        lang,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                          color: selected ? AppColors.brand : AppColors.textPrimary,
                        ),
                      ),
                      const Spacer(),
                      if (selected)
                        const Icon(Icons.check_rounded, size: 20, color: AppColors.brand),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _showFilterPicker() {
    const filters = ['All', 'Remote', 'Full-time', 'Part-time', 'Contract'];
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Default Job Filter',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            ...filters.map((filter) {
              final selected = _defaultFilter == filter;
              return GestureDetector(
                onTap: () {
                  setState(() => _defaultFilter = filter);
                  Get.back();
                  _showSaved('Default filter set to ${filter == 'All' ? 'All Jobs' : filter}');
                },
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.brandLight : AppColors.surfaceVariant,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selected ? AppColors.brand : AppColors.border,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        filter == 'All' ? 'All Jobs' : filter,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                          color: selected ? AppColors.brand : AppColors.textPrimary,
                        ),
                      ),
                      const Spacer(),
                      if (selected)
                        const Icon(Icons.check_rounded, size: 20, color: AppColors.brand),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}
