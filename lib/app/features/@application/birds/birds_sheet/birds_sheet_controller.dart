import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/network/api_caller_provider.dart';
import '../../../../core/network_response/network_response.dart';
import '../../../../core/values/constants/app_urls.dart';
import '../../auth/providers/auth_service_provider.dart';
import '../birds_sheet/view_models/bird_view_model.dart';
import 'ui/birds_sheet_ui_state.dart';

class BirdsSheetController extends AutoDisposeNotifier<BirdsSheetUiState> {
  @override
  BirdsSheetUiState build() {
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

  BirdsSheetUiState _onInit() => BirdsSheetUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required String? sex,
    required bool? isTester,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required List<int> selectedIds,
    required bool isSingleSelectionMode,
    bool? isFoster,
  }) {
    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      sex: sex,
      isTester: isTester,
      selectedIds: selectedIds,
      isSingleSelectionMode: isSingleSelectionMode,
      isLoading: true,
      viewModels: [],
      isFoster: isFoster == true ? 1 : null,
    );

    getAllBirds(
      onFailure: onFailure,
    );
  }

  void getPage({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    if (state.isPaging || state.paging.nextPage == -1 || state.isLoading) {
      return;
    }

    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: state.paging.nextPage,
      ),
      isPaging: true,
    );

    getAllBirds(
      onFailure: onFailure,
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
    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      isPaging: false,
    );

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
    if (state.search == null || state.search?.isEmpty == true) {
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

  void closeSearch({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      search: '',
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      isPaging: false,
    );

    getAllBirds(
      onFailure: onFailure,
    );
  }

  void updateState({
    required BirdsSheetUiState newState,
  }) {
    state = newState;
  }

  Future<void> getAllBirds({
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
    await apiCaller.get(
      url: AppUrls.birdsGetAll(
        null,
        state.search,
        state.sex,
        null,
        null,
        null,
        state.isFoster,
      ),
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
          );

          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );

          return;
        }

        final viewModels = networkResponse.dataList
            .map(
              (element) => BirdViewModel(
                data: Bird(
                  id: element.id,
                  birdId: element.birdId,
                  userId: element.userId,
                  sireId: element.sireId,
                  damId: element.damId,
                  colorId: element.colorId,
                  colorModifierId: element.colorModifierId,
                  hatchYear: element.hatchYear,
                  ringNumber: element.ringNumber,
                  sex: element.sex,
                  status: element.status,
                  remarks: element.remarks,
                  isFoster: element.isFoster,
                  eggDates: element.eggDates,
                  cageNumber: element.cageNumber,
                  maleRingNumber: element.maleRingNumber,
                  henRingNumber: element.henRingNumber,
                  createdAt: element.createdAt,
                  updatedAt: element.updatedAt,
                  deletedAt: element.deletedAt,
                  markings: element.markings,
                  patterns: element.patterns,
                  primaryImage: element.primaryImage,
                  color: element.color,
                  colorModifier: element.colorModifier,
                  images: element.images,
                  sire: element.sire,
                  dam: element.dam,
                  fosterHistory: element.fosterHistory,
                  fosterYoungsters: element.fosterYoungsters,
                ),
                isSelected: state.selectedIds.contains(
                  element.id,
                ),
              ),
            )
            .toList();

        state = state.copyWith(
          isLoading: false,
          viewModels: [
            ...viewModels,
          ],
        );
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

  void refresh({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      isLoading: true,
      viewModels: [],
    );

    getAllBirds(
      onFailure: onFailure,
    );
  }

  void selectCategory({
    required BirdViewModel viewModel,
  }) {
    final Set<int> updatedSelectedIds = Set<int>.from(
      state.selectedIds,
    );
    final List<BirdViewModel> updatedViewModels = state.viewModels.map(
      (
        item,
      ) {
        if (item == viewModel) {
          if (item.isSelected) {
            updatedSelectedIds.remove(
              viewModel.data.id,
            );
          } else {
            if (state.isSingleSelectionMode) {
              updatedSelectedIds.clear();
            }
            updatedSelectedIds.add(
              viewModel.data.id,
            );
          }

          return item.copyWith(
            isSelected: !item.isSelected,
          );
        }

        if (state.isSingleSelectionMode && item.isSelected) {
          return item.copyWith(
            isSelected: false,
          );
        }

        return item;
      },
    ).toList();

    final List<BirdViewModel> updatedSelectedViewModels = updatedViewModels
        .where(
          (vm) => vm.isSelected,
        )
        .toList();

    state = state.copyWith(
      selectedIds: updatedSelectedIds.toList(),
      viewModels: updatedViewModels,
      selectedViewModels: updatedSelectedViewModels,
      isSelectionModeEnabled: updatedSelectedIds.isNotEmpty,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions}
}
