import 'package:birds_mobile/app/core/network/api_caller_provider.dart';
import 'package:birds_mobile/app/core/network_response/network_response.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/auth/providers/auth_service_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/view_models/bird_view_model.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'ui/pedigree_list_ui_state.dart';

class PedigreeListController extends AutoDisposeNotifier<PedigreeListUiState> {
  @override
  PedigreeListUiState build() {
    return PedigreeListUiState.defaultObj();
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
      state = state.copyWith(isLoadingMore: true);
    } else {
      state = state.copyWith(isLoading: true);
    }

    final apiCaller = ref.read(apiCallerProvider);

    final url = AppUrls.pedigreeGetAll(
      state.page,
      state.search,
      state.sex,
      '', // status
      state.colorId,
      state.year,
      12, // per_page
    );

    await apiCaller.get(
      url: url,
      token: await ref.read(authServiceProvider).token,
      onSuccess: (dynamic data) async {
        // Handle nested 'birds' key in pedigree/getAll response
        final adjustedData =
            (data is Map<String, dynamic> && data['data'] is Map && data['data']['birds'] != null) ? {...data, 'data': data['data']['birds']} : data;

        final networkResponse = NetworkResponse.fromJson<Bird>(
          adjustedData,
          Bird.fromJson,
        );

        if (!networkResponse.isSuccess) {
          state = state.copyWith(
            isLoading: false,
            isLoadingMore: false,
          );
          onFailure(networkResponse.message, DialogTypeEnum.error);
          return;
        }

        final newViewModels = networkResponse.dataList.map((element) => BirdViewModel(bird: element)).toList();

        final hasMore = (networkResponse.paging?.pageNumber ?? 0) < (networkResponse.paging?.totalPages ?? 0);

        state = state.copyWith(
          isLoading: false,
          isLoadingMore: false,
          viewModels: isLoadMore ? [...state.viewModels, ...newViewModels] : newViewModels,
          hasMore: hasMore,
        );
      },
      onError: (key, errorMessage) async {
        state = state.copyWith(isLoading: false, isLoadingMore: false);
        onFailure(errorMessage, DialogTypeEnum.error);
      },
    );
  }

  void updateFilter({
    String? search,
    String? sex,
    int? colorId,
    int? year,
    bool clearColorId = false,
    bool clearYear = false,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      search: search ?? state.search,
      sex: sex ?? state.sex,
      colorId: colorId,
      year: year,
      clearColorId: clearColorId,
      clearYear: clearYear,
      page: 1,
    );
    getAllBirds(onFailure: onFailure);
  }

  void loadNextPage({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(page: state.page + 1);
    getAllBirds(onFailure: onFailure, isLoadMore: true);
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
    getAllBirds(onFailure: onFailure);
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
      clearColorId: true,
      clearYear: true,
      page: 1,
    );
    getAllBirds(onFailure: onFailure);
  }
}
