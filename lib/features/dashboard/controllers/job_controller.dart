import 'dart:io';
import 'package:get/get.dart';
import '../../../core/services/search_history_service.dart';
import '../models/job_model.dart';
import '../services/job_service.dart';

enum LoadingStatus { idle, loading, success, failure }

class JobController extends GetxController {
  final JobService _service = JobService();
  final SearchHistoryService _searchHistoryService = SearchHistoryService();

  // --- Observable State ---
  final RxList<JobModel> allJobs = <JobModel>[].obs;
  final RxList<JobModel> displayedJobs = <JobModel>[].obs;
  final RxSet<String> bookmarkedSlugs = <String>{}.obs;
  final RxList<String> searchHistory = <String>[].obs;
  final Rx<LoadingStatus> status = LoadingStatus.idle.obs;
  final RxString errorMessage = ''.obs;
  final RxString searchQuery = ''.obs;
  final RxString jobTypeFilter = 'All'.obs;
  final RxBool isShowingBookmarked = false.obs;
  final RxBool isLoadingMore = false.obs;
  final RxBool hasNextPage = true.obs;

  int _currentPage = 1;
  static const int _paginationThreshold = 5;

  @override
  void onInit() {
    super.onInit();
    loadJobs();
    _loadSearchHistory();
    // React to search changes with debounce
    debounce(
      searchQuery,
      (_) => _applyFilters(),
      time: const Duration(milliseconds: 350),
    );
    ever(isShowingBookmarked, (_) => _applyFilters());
  }

  Future<void> _loadSearchHistory() async {
    searchHistory.assignAll(await _searchHistoryService.load());
  }

  // ─── Network Helper ──────────────────────────────────────────────────────

  Future<bool> _hasInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  // ─── Public API ──────────────────────────────────────────────────────────

  Future<void> loadJobs({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      allJobs.clear();
      hasNextPage.value = true;
    }
    status.value = LoadingStatus.loading;
    errorMessage.value = '';

    if (!await _hasInternet()) {
      errorMessage.value = 'Failed to connect. Check your internet connection.';
      status.value = LoadingStatus.failure;
      return;
    }

    try {
      final result = await _service.fetchJobs(page: _currentPage);
      allJobs.addAll(result.jobs);
      hasNextPage.value = result.hasNextPage;
      status.value = LoadingStatus.success;
      _applyFilters();
    } on ApiException catch (err) {
      errorMessage.value = err.message;
      status.value = LoadingStatus.failure;
    } catch (_) {
      errorMessage.value = 'Something went wrong. Please try again.';
      status.value = LoadingStatus.failure;
    }
  }

  Future<void> pullToRefresh() => loadJobs(refresh: true);

  Future<void> loadMoreJobs() async {
    if (isLoadingMore.value || !hasNextPage.value) return;
    isLoadingMore.value = true;

    if (!await _hasInternet()) {
      isLoadingMore.value = false;
      Get.snackbar(
        'Load Error',
        'Check your internet connection.',
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 3),
      );
      return;
    }

    _currentPage++;

    try {
      final result = await _service.fetchJobs(page: _currentPage);
      allJobs.addAll(result.jobs);
      hasNextPage.value = result.hasNextPage;
      _applyFilters();
    } on ApiException catch (err) {
      _currentPage--; // rollback
      Get.snackbar(
        'Load Error',
        err.message,
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoadingMore.value = false;
    }
  }

  void onSearchChanged(String query) {
    searchQuery.value = query.trim();
  }

  Future<void> submitSearch(String query) async {
    final trimmed = query.trim();
    searchQuery.value = trimmed;
    _applyFilters();
    if (trimmed.isNotEmpty) {
      searchHistory.assignAll(await _searchHistoryService.add(trimmed));
    }
  }

  Future<void> selectSearchHistory(String query) async {
    searchQuery.value = query;
    _applyFilters();
    searchHistory.assignAll(await _searchHistoryService.add(query));
  }

  Future<void> removeSearchHistoryItem(String query) async {
    searchHistory.assignAll(await _searchHistoryService.remove(query));
  }

  Future<void> clearSearchHistory() async {
    searchHistory.clear();
    await _searchHistoryService.clear();
  }

  void toggleBookmark(JobModel job) {
    if (bookmarkedSlugs.contains(job.slug)) {
      bookmarkedSlugs.remove(job.slug);
    } else {
      bookmarkedSlugs.add(job.slug);
    }
    // Re-filter if we're browsing saved tab
    if (isShowingBookmarked.value) _applyFilters();
  }

  bool isBookmarked(String slug) => bookmarkedSlugs.contains(slug);

  void toggleBookmarkedView() {
    isShowingBookmarked.value = !isShowingBookmarked.value;
  }

  void clearSearch() {
    searchQuery.value = '';
    _applyFilters();
  }

  void setJobTypeFilter(String filter) {
    jobTypeFilter.value = filter;
    _applyFilters();
  }

  // ─── Pagination helper (called from scroll listener) ─────────────────────

  void onScrolledNearEnd(int currentIndex) {
    final source = _sourceList;
    if (currentIndex >= source.length - _paginationThreshold) {
      loadMoreJobs();
    }
  }

  // ─── Private helpers ─────────────────────────────────────────────────────

  List<JobModel> get _sourceList =>
      isShowingBookmarked.value
          ? allJobs.where((j) => bookmarkedSlugs.contains(j.slug)).toList()
          : allJobs;

  void _applyFilters() {
    final query = searchQuery.value.toLowerCase();
    var filtered = _sourceList;

    if (query.isNotEmpty) {
      filtered = filtered.where((job) {
        return job.title.toLowerCase().contains(query) ||
            job.companyName.toLowerCase().contains(query) ||
            job.location.toLowerCase().contains(query);
      }).toList();
    }

    final typeFilter = jobTypeFilter.value;
    if (typeFilter != 'All') {
      if (typeFilter == 'Remote') {
        filtered = filtered.where((job) => job.isRemote).toList();
      } else {
        filtered = filtered.where((job) => job.jobType.toLowerCase().contains(typeFilter.toLowerCase())).toList();
      }
    }

    displayedJobs.assignAll(filtered);
  }

  // ─── Getters ─────────────────────────────────────────────────────────────

  int get savedCount => bookmarkedSlugs.length;
  bool get isInitialLoading =>
      status.value == LoadingStatus.loading && allJobs.isEmpty;
  bool get hasFailed => status.value == LoadingStatus.failure;
  bool get isEmpty =>
      status.value == LoadingStatus.success && displayedJobs.isEmpty;
}
