import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/profile_sub_screen.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileSubScreen(
      title: 'Help Center',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.brand, AppColors.brandDark],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.support_agent_rounded,
                  color: AppColors.textInverse,
                  size: 32,
                ),
                SizedBox(height: 12),
                Text(
                  'How can we help?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textInverse,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Find answers to common questions or reach out to our support team.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: AppColors.textInverse,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const ProfileSectionTitle(title: 'FREQUENTLY ASKED'),
          const ProfileFaqTile(
            question: 'How do I save a job?',
            answer:
                'Tap the heart icon on any job listing to save it. View all saved jobs from the Bookmarks tab in the bottom navigation.',
          ),
          const ProfileFaqTile(
            question: 'How do I apply for a job?',
            answer:
                'Open a job detail page and tap "Apply Now". You will be redirected to the employer\'s application page in your browser.',
          ),
          const ProfileFaqTile(
            question: 'Can I search for remote jobs?',
            answer:
                'Yes. Use the search bar on the home screen or open the filter sheet to select Remote, Full-time, Part-time, or Contract.',
          ),
          const ProfileFaqTile(
            question: 'Why are some jobs not loading?',
            answer:
                'Check your internet connection and pull down on the home screen to refresh. If the problem continues, try again later.',
          ),
          const SizedBox(height: 20),
          const ProfileSectionTitle(title: 'CONTACT US'),
          ProfileInfoCard(
            icon: Icons.email_outlined,
            iconColor: AppColors.brand,
            iconBg: AppColors.brandLight,
            title: 'Email Support',
            body: 'support@hirehub.com — We typically respond within 24 hours.',
          ),
          const SizedBox(height: 10),
          ProfileInfoCard(
            icon: Icons.chat_bubble_outline_rounded,
            iconColor: AppColors.tagGreenFg,
            iconBg: AppColors.tagGreen,
            title: 'Live Chat',
            body: 'Chat support is available Monday to Friday, 9 AM – 6 PM.',
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                Get.snackbar(
                  'Message Sent',
                  'Our team will get back to you shortly.',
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
              icon: const Icon(Icons.send_rounded, size: 18),
              label: const Text('Send a Message'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brand,
                foregroundColor: AppColors.textInverse,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
