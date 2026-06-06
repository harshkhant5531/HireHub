import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_html/flutter_html.dart';
import '../../../core/theme/app_colors.dart';
import '../../dashboard/models/job_model.dart';
import '../../dashboard/controllers/job_controller.dart';

class DetailScreen extends StatefulWidget {
  final JobModel job;

  const DetailScreen({super.key, required this.job});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final JobController _jobCtrl = Get.find<JobController>();
  bool _isLaunching = false;

  Future<void> _openApplyUrl() async {
    if (_isLaunching) return;
    setState(() => _isLaunching = true);

    final uri = Uri.tryParse(widget.job.applyUrl);
    if (uri == null || !(await canLaunchUrl(uri))) {
      Get.snackbar(
        'Cannot Open',
        'Application URL is not available.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    } else {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }

    if (mounted) setState(() => _isLaunching = false);
  }

  Future<void> _shareJob() async {
    final text = 'Check out this amazing role on HireHub!\n\n*${widget.job.title}* at ${widget.job.companyName}\n\nApply here: ${widget.job.applyUrl}';
    
    // Using standard https WA link ensures it launches the browser which correctly bounces 
    // to the app, bypassing strict Android 11+ intent filter blocking issues.
    final whatsappUrl = Uri.parse("https://wa.me/?text=${Uri.encodeComponent(text)}");
    
    try {
      if (await canLaunchUrl(whatsappUrl)) {
        await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
        return;
      }
    } catch (_) {}

    // Fallback: Copy to clipboard
    Clipboard.setData(ClipboardData(text: text));
    Get.snackbar(
      'Copied to Clipboard!',
      'Link copied instead.',
      snackPosition: SnackPosition.TOP, // Switched to TOP to ensure it is always visible
      backgroundColor: AppColors.surfaceVariant,
      colorText: AppColors.textPrimary,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(16),
    );
  }

  @override
  Widget build(BuildContext context) {
    final job = widget.job;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(job),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildJobHeader(job),
                    const Divider(height: 1, color: AppColors.border),
                    _buildDescriptionSection(job),
                  ],
                ),
              ),
            ),
            _buildBottomApplyBar(job),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(JobModel job) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: [
          // Back button
          GestureDetector(
            onTap: () => Get.back(),
            child: const Icon(
              Icons.arrow_back_rounded,
              size: 24,
              color: AppColors.textPrimary,
            ),
          ),
          const Spacer(),
          // Bookmark button
          Obx(() {
            final saved = _jobCtrl.isBookmarked(job.slug);
            return GestureDetector(
              onTap: () => _jobCtrl.toggleBookmark(job),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Icon(
                  saved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_outline_rounded,
                  size: 24,
                  color: saved ? AppColors.brand : AppColors.textPrimary,
                ),
              ),
            );
          }),
          const SizedBox(width: 8),
          // Share button
          GestureDetector(
            onTap: _shareJob,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Icon(
                Icons.share_outlined,
                size: 22,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJobHeader(JobModel job) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _LargeCompanyAvatar(job: job),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  job.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  job.companyName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: AppColors.textMuted,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        job.location,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection(JobModel job) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Job Description',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          if (job.description.isEmpty)
            const Text(
              'No description available.',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                height: 1.6,
              ),
            )
          else
            Html(
              data: job.description,
              style: {
                'body': Style(
                  fontSize: FontSize(14),
                  color: AppColors.textPrimary,
                  lineHeight: LineHeight(1.6),
                  margin: Margins.zero,
                  padding: HtmlPaddings.zero,
                ),
                'p': Style(margin: Margins.only(bottom: 10)),
                'ul': Style(margin: Margins.only(left: 16, bottom: 10)),
                'li': Style(margin: Margins.only(bottom: 4)),
                'strong': Style(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
                'h1': Style(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  fontSize: FontSize(16),
                ),
                'h2': Style(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  fontSize: FontSize(15),
                ),
                'h3': Style(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  fontSize: FontSize(14),
                ),
              },
            ),
        ],
      ),
    );
  }

  Widget _buildBottomApplyBar(JobModel job) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        14,
        20,
        14 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          // Globe icon button
          GestureDetector(
            onTap: _openApplyUrl,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(
                Icons.language_rounded,
                size: 22,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Apply Now button
          Expanded(
            child: SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _isLaunching ? null : _openApplyUrl,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.brand,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: _isLaunching
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Apply Now',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.open_in_new_rounded, size: 16),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Large Company Avatar ─────────────────────────────────────────────────────

class _LargeCompanyAvatar extends StatelessWidget {
  final JobModel job;
  const _LargeCompanyAvatar({required this.job});

  @override
  Widget build(BuildContext context) {
    final seed = job.companyName.hashCode;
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
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Center(
        child: Text(
          job.initials,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: fg,
          ),
        ),
      ),
    );
  }
}
