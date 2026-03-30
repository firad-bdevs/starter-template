import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/logger.dart';
import '../model/home_model.dart';
import '../service/home_service.dart';

class HomeController extends GetxController {
  final HomeService homeService;

  HomeController({required this.homeService});

  final RxBool isLoading = false.obs;
  final RxBool isMoreLoading = false.obs;
  final RxString errorMsg = ''.obs;

  final RxList<HomeModel> posts = <HomeModel>[].obs;
  final ScrollController scrollController = ScrollController();

  int _currentPage = 1;
  final int _limit = 10;
  bool _hasMoreData = true;

  @override
  void onInit() {
    super.onInit();
    _fetchInitialData();
    scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (!scrollController.hasClients) return;
    try {
      final position = scrollController.positions.last;
      if (position.extentAfter < 200) {
        _loadMoreData();
      }
    } catch (e) {
      // Ignore scroll check errors safely during route rebuilds
    }
  }

  Future<void> _fetchInitialData() async {
    try {
      if (posts.isEmpty) {
        isLoading.value = true;
      }
      errorMsg.value = '';
      _currentPage = 1;
      _hasMoreData = true;

      final data = await homeService.fetchPosts(_currentPage, _limit);
      posts.clear();
      posts.addAll(data);
      if (data.length < _limit) {
        _hasMoreData = false;
      }
    } catch (e) {
      errorMsg.value = e.toString().replaceAll('Exception: ', '');
      AppLogger.logError('Failed to fetch initial data', e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadMoreData() async {
    if (isMoreLoading.value || isLoading.value || !_hasMoreData) return;

    try {
      isMoreLoading.value = true;
      _currentPage++;
      final data = await homeService.fetchPosts(_currentPage, _limit);
      if (data.isEmpty || data.length < _limit) {
        _hasMoreData = false;
      }
      posts.addAll(data);
    } catch (e) {
      // Revert pagination if fail
      _currentPage--;
      AppLogger.logError('Failed to load more data', e);
      // Optional: show a snackbar for error
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''));
    } finally {
      isMoreLoading.value = false;
    }
  }

  Future<void> refreshData() async {
    await _fetchInitialData();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
