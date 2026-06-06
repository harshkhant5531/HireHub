import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../controllers/job_controller.dart';
import '../widgets/job_list_item.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/shimmer_list_item.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/error_state_widget.dart';
import '../../detail/views/detail_screen.dart';
import '../../profile/views/profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  final JobController controller = Get.find<JobController>();
  final ScrollController scrollCtrl = ScrollController();
  int _currentNavIndex = 0;

  @override
  void initState() {
    super.initState();
    scrollCtrl.addListener(() {
      if (!scrollCtrl.hasClients) return;
      if (scrollCtrl.position.pixels >=
          scrollCtrl.position.maxScrollExtent - 300) {
        if (!controller.hasFailed && controller.allJobs.isNotEmpty) {
          controller.loadMoreJobs();
        }
      }
    });
  }

  @override
  void dispose() {
    scrollCtrl.dispose();
    super.dispose();
  }

  void _onNavTap(int index) {
    setState(() => _currentNavIndex = index);
    if (index == 1) {
      if (!controller.isShowingBookmarked.value) {
        controller.toggleBookmarkedView();
      }
    } else {
      if (controller.isShowingBookmarked.value) {
        controller.toggleBookmarkedView();
      }
    }
  }

  void _showFilterSheet() {
    final types = ['All', 'Remote', 'Full-time', 'Part-time', 'Contract'];
    // Local copy of currently selected filter to show immediately
    String current = controller.jobTypeFilter.value;

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Filter Jobs',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 12,
              children: types.map((type) {
                final isSelected = type == current;
                return GestureDetector(
                  onTap: () {
                    controller.setJobTypeFilter(type);
                    Get.back();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.brand : AppColors.surfaceVariant,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? AppColors.brand : AppColors.border,
                      ),
                    ),
                    child: Text(
                      type == 'All' ? 'All Jobs' : type,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.white : AppColors.textSecondary,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: _currentNavIndex == 2
          ? const ProfileScreen()
          : SafeArea(
              child: RefreshIndicator(
                onRefresh: controller.pullToRefresh,
                color: AppColors.brand,
                backgroundColor: AppColors.surface,
                child: CustomScrollView(
                  controller: scrollCtrl,
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  slivers: [
                    _buildAppBar(),
                    _buildHeroSection(),
                    _buildSearchBar(),
                    _buildSectionLabel(),
                    _buildJobListSection(),
                    _buildLoadMoreIndicator(),
                    const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  ],
                ),
              ),
            ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildAppBar() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        child: Row(
          children: [
            const Text(
              'HireHub',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
                letterSpacing: -0.3,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                Get.snackbar(
                  'Notifications',
                  'No notifications are available at the moment.',
                  snackPosition: SnackPosition.TOP,
                  backgroundColor: AppColors.surfaceVariant,
                  colorText: AppColors.textPrimary,
                  duration: const Duration(seconds: 2),
                  margin: const EdgeInsets.all(16),
                  icon: const Icon(
                    Icons.notifications_off_outlined,
                    color: AppColors.textSecondary,
                  ),
                );
              },
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border),
                ),
                child: const Icon(
                  Icons.notifications_outlined,
                  size: 20,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Find your',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w400,
                color: AppColors.textPrimary,
                height: 1.2,
              ),
            ),
            const Row(
              children: [
                Text(
                  'Dream Job ',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                    height: 1.2,
                    letterSpacing: -0.5,
                  ),
                ),
                Text('💼', style: TextStyle(fontSize: 24)),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Explore thousands of job opportunities',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        child: Obx(
          () => SearchBarWidget(
            query: controller.searchQuery.value,
            searchHistory: controller.searchHistory.toList(),
            onChanged: controller.onSearchChanged,
            onSubmitted: controller.submitSearch,
            onClear: controller.clearSearch,
            onFilterTap: _showFilterSheet,
            onHistorySelect: controller.selectSearchHistory,
            onHistoryRemove: controller.removeSearchHistoryItem,
            onHistoryClear: controller.clearSearchHistory,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionLabel() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
        child: Obx(() {
          final label = controller.isShowingBookmarked.value
              ? 'Saved Jobs'
              : controller.searchQuery.value.isNotEmpty
                  ? 'Results for "${controller.searchQuery.value}"'
                  : 'Recent Jobs';
          return Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          );
        }),
      ),
    );
  }

  Widget _buildJobListSection() {
    return Obx(() {
      if (controller.isInitialLoading) {
        return SliverList(
          delegate: SliverChildBuilderDelegate(
            (_, i) => const ShimmerListItem(),
            childCount: 8,
          ),
        );
      }
      if (controller.hasFailed) {
        return SliverFillRemaining(
          child: ErrorStateWidget(
            message: controller.errorMessage.value,
            onRetry: controller.loadJobs,
          ),
        );
      }
      if (controller.isEmpty) {
        return SliverFillRemaining(
          child: EmptyStateWidget(
            isSearching: controller.searchQuery.value.isNotEmpty,
            isBookmarkFilter: controller.isShowingBookmarked.value,
          ),
        );
      }

      final jobs = controller.displayedJobs;
      return SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final job = jobs[index];
            final isLast = index == jobs.length - 1;
            return _FadeSlideIn(
              index: index,
              child: JobListItem(
                job: job,
                showDivider: !isLast,
                onTap: () => Get.to(
                  () => DetailScreen(job: job),
                  transition: Transition.cupertino,
                ),
                onBookmarkToggle: () => controller.toggleBookmark(job),
              ),
            );
          },
          childCount: jobs.length,
        ),
      );
    });
  }

  Widget _buildLoadMoreIndicator() {
    return Obx(() {
      if (!controller.isLoadingMore.value) {
        return const SliverToBoxAdapter(child: SizedBox.shrink());
      }
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20),
          child: Center(
            child: SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: AppColors.brand,
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              _NavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                isActive: _currentNavIndex == 0,
                onTap: () => _onNavTap(0),
              ),
              Obx(
                () => _NavItem(
                  icon: Icons.bookmark_outline_rounded,
                  activeIcon: Icons.bookmark_rounded,
                  label: 'Bookmarks',
                  isActive: _currentNavIndex == 1,
                  badgeCount: controller.savedCount,
                  onTap: () => _onNavTap(1),
                ),
              ),
              _NavItem(
                icon: Icons.person_outline_rounded,
                label: 'Profile',
                isActive: _currentNavIndex == 2,
                onTap: () => _onNavTap(2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Fade + Slide animation wrapper ─────────────────────────────────────────

class _FadeSlideIn extends StatefulWidget {
  final int index;
  final Widget child;

  const _FadeSlideIn({required this.index, required this.child});

  @override
  State<_FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<_FadeSlideIn>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration:
          Duration(milliseconds: 300 + (widget.index * 35).clamp(0, 350)),
    );
    _opacity = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

// ─── Bottom Nav Item ─────────────────────────────────────────────────────────

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData? activeIcon;
  final String label;
  final bool isActive;
  final int badgeCount;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    this.activeIcon,
    required this.label,
    required this.isActive,
    this.badgeCount = 0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  isActive ? (activeIcon ?? icon) : icon,
                  size: 24,
                  color: isActive ? AppColors.brand : AppColors.textMuted,
                ),
                if (badgeCount > 0)
                  Positioned(
                    right: -6,
                    top: -4,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: const BoxDecoration(
                        color: AppColors.danger,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '$badgeCount',
                          style: const TextStyle(
                            fontSize: 9,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                color: isActive ? AppColors.brand : AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 2),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: isActive ? 20 : 0,
              height: 3,
              decoration: BoxDecoration(
                color: AppColors.brand,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
