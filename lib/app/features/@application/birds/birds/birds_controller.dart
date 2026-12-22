import 'dart:math';
import 'package:birds_mobile/app/core/network/api_caller_provider.dart';
import 'package:birds_mobile/app/core/network_response/network_response.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/auth/providers/auth_service_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/view_models/bird_view_model.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'ui/birds_ui_state.dart';

class BirdsController extends AutoDisposeNotifier<BirdsUiState> {
  @override
  BirdsUiState build() {
    ///region Lifecycle

    final state = _onInit();

    ref.onResume(
      () {
        _onResume();
      },
    );

    ref.onCancel(
      () {
        _onCancel();
      },
    );

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle

  BirdsUiState _onInit() => BirdsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events
  void afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    if (state.isFoster) {
      showFoster(
        onFailure: onFailure,
      );
    } else {
      showBirds(
        onFailure: onFailure,
      );
    }
  }

  void updateState({
    required BirdsUiState newState,
  }) {
    state = newState;
  }

  Future<void> getAllBirds({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    bool isLoadMore = false,
  }) async {
    if (isLoadMore) {
      if (state.isLoadingMore || !state.hasMore) {
        return;
      }
      state = state.copyWith(
        isLoadingMore: true,
      );
    } else {
      state = state.copyWith(
        isLoading: true,
      );
    }

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    final url = AppUrls.birdsGetAll(
      state.page,
      state.search,
      state.sex,
      state.status,
      state.colorId,
      state.year,
      state.isFoster == true ? 1 : 0,
    );

    await apiCaller.get(
      url: url,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {},
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<Bird>(
          data,
          Bird.fromJson,
        );

        if (!networkResponse.isSuccess) {
          state = state.copyWith(
            isLoading: false,
            isLoadingMore: false,
          );

          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );

          return;
        }

        final newViewModels = networkResponse.dataList
            .map(
              (element) => BirdViewModel(
                bird: element,
              ),
            )
            .toList();

        final hasMore = (networkResponse.paging?.pageNumber ?? 0) < (networkResponse.paging?.totalPages ?? 0);

        state = state.copyWith(
          isLoading: false,
          isLoadingMore: false,
          viewModels: isLoadMore
              ? [
                  ...state.viewModels,
                  ...newViewModels,
                ]
              : newViewModels,
          hasMore: hasMore,
        );

        _updateBirdOfTheDay();
      },
      onError: (
        key,
        errorMessage,
      ) async {
        state = state.copyWith(
          isLoading: false,
          isLoadingMore: false,
        );

        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  void loadNextPage({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      page: state.page + 1,
    );

    getAllBirds(
      onFailure: onFailure,
      isLoadMore: true,
    );
  }

  void refresh({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      isLoading: true,
      viewModels: [],
      page: 1,
      hasMore: false,
    );

    getAllBirds(
      onFailure: onFailure,
    );
  }

  Future<void> delete({
    required int? id,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      isLoading: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.delete(
      url: AppUrls.deleteBird(id),
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {},
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<Unit>(
          data,
          null,
        );

        if (!networkResponse.isSuccess) {
          state = state.copyWith(
            isLoading: false,
          );
          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );
          return;
        }

        state = state.copyWith(
          isLoading: false,
        );

        getAllBirds(onFailure: onFailure);
      },
      onError: (
        key,
        errorMessage,
      ) async {
        state = state.copyWith(
          isLoading: false,
        );

        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  void toggleIsFoster({
    required bool isFoster,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      isFoster: isFoster,
    );
  }

  bool back() {
    state = state.copyWith(
      showBirds: false,
    );
    return true;
  }

  void showFoster({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      showBirds: true,
      isFoster: true,
      page: 1, // Reset to page 1
    );

    getAllBirds(
      onFailure: onFailure,
    );
  }

  void showBirds({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      showBirds: true,
      isFoster: false,
      page: 1, // Reset to page 1
    );

    getAllBirds(
      onFailure: onFailure,
    );
  }

  void updateFilter({
    String? search,
    String? sex,
    String? status,
    int? colorId,
    int? year,
    int? markingId,
    bool clearColorId = false,
    bool clearYear = false,
    bool clearMarkingId = false,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      search: search ?? state.search,
      sex: sex ?? state.sex,
      status: status ?? state.status,
      colorId: colorId,
      year: year,
      markingId: markingId,
      clearColorId: clearColorId,
      clearYear: clearYear,
      clearMarkingId: clearMarkingId,
      page: 1, // Reset to page 1 on filter change
    );
  }

  void updateSearchText({
    required String searchText,
  }) {
    if (searchText == state.search) {
      return;
    }

    state = state.copyWith(
      search: searchText,
    );
  }

  void search({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith();

    getAllBirds(
      onFailure: onFailure,
    );
  }

  void clearSearch({
    required TextEditingController controller,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    if (state.search.isEmpty == true) {
      return;
    }

    state = state.copyWith(
      search: '',
    );

    controller.clear();

    getAllBirds(
      onFailure: onFailure,
    );
  }

  void clearSex() {
    state = state.copyWith(
      sex: '',
    );
  }

  void clearStatus() {
    state = state.copyWith(
      status: '',
    );
  }

  void clearColor() {
    state = state.copyWith(
      clearColorId: true,
    );
  }

  void clearYear() {
    state = state.copyWith(
      clearYear: true,
    );
  }

  void clearMarking() {
    state = state.copyWith(
      clearMarkingId: true,
    );
  }

  void closeSearch({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      search: '',
    );

    getAllBirds(
      onFailure: onFailure,
    );
  }

  void clearFilters({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      search: '',
      sex: '',
      status: '',
      clearColorId: true,
      clearYear: true,
      clearMarkingId: true,
      page: 1,
    );

    getAllBirds(
      onFailure: onFailure,
    );
  }

  ///endregion Events

  ///region Private functions
  void _updateBirdOfTheDay() {
    if (state.viewModels.isEmpty) {
      state = state.copyWith(
        clearBirdOfTheDay: true,
      );
      return;
    }

    // Seed Random with the current date (YYYYMMDD) to ensure the same bird is picked all day
    final now = DateTime.now();
    final seed = now.year * 10000 + now.month * 100 + now.day;
    final random = Random(seed);

    final index = random.nextInt(
      state.viewModels.length,
    );
    state = state.copyWith(
      birdOfTheDay: state.viewModels[index],
    );
  }

  ///endregion Private functions
}
