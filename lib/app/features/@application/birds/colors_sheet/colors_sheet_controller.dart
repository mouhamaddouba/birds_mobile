import 'package:flutter/cupertino.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../l10n/providers/app_localization_provider.dart';
import '../../../../core/network/api_caller_provider.dart';
import '../../../../core/network_response/network_response.dart';
import '../../../../core/values/constants/app_urls.dart';
import '../../../../global_widgets/app_default_dialog_widget.dart';
import '../../auth/providers/auth_service_provider.dart';
import '../../dashboard/presentation/dashboard/models/color/color_model.dart';
import '../colors_sheet/view_models/color_view_model.dart';
import 'ui/colors_sheet_ui_state.dart';

class ColorsSheetController extends AutoDisposeNotifier<ColorsSheetUiState> {
  @override
  ColorsSheetUiState build() {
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

  ColorsSheetUiState _onInit() => ColorsSheetUiState.defaultObj();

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
    required List<int> selectedIds,
    required bool isSingleSelectionMode,
  }) {
    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      selectedIds: selectedIds,
      isSingleSelectionMode: isSingleSelectionMode,
      isLoading: true,
      viewModels: [],
    );

    getAllColors(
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

    getAllColors(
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

    getAllColors(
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

    controller.clear();

    state = state.copyWith(
      search: '',
      searchViewModels: [
        ...state.viewModels,
      ],
    );

    // getAllColors(
    //   onFailure: onFailure,
    // );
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
      // searchViewModels: [
      //   ...state.viewModels,
      // ],
    );

    // getAllColors(
    //   onFailure: onFailure,
    // );
  }

  void updateState({
    required ColorsSheetUiState newState,
  }) {
    state = newState;
  }

  Future<void> getAllColors({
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
      url: AppUrls.colors,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {},
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<ColorModel>(
          data,
          ColorModel.fromJson,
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

        var viewModels = [];
        viewModels.addAll(
          networkResponse.dataList!.map(
            (e) => ColorViewModel(
              data: e,
              isSelected: state.selectedIds.contains(
                e.id,
              ),
            ),
          ),
        );

        state = state.copyWith(
          isLoading: false,
          colors: networkResponse.dataList!,
          viewModels: [
            ...viewModels,
          ],
          searchViewModels: [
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

    getAllColors(
      onFailure: onFailure,
    );
  }

  void selectCategory({
    required ColorViewModel viewModel,
  }) {
    final Set<int> updatedSelectedIds = Set<int>.from(
      state.selectedIds,
    );
    final List<ColorViewModel> updatedViewModels = state.searchViewModels.map(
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

    final List<ColorViewModel> updatedSelectedViewModels = updatedViewModels
        .where(
          (vm) => vm.isSelected,
        )
        .toList();

    state = state.copyWith(
      selectedIds: updatedSelectedIds.toList(),
      viewModels: updatedViewModels,
      searchViewModels: updatedViewModels,
      selectedViewModels: updatedSelectedViewModels,
      isSelectionModeEnabled: updatedSelectedIds.isNotEmpty,
    );
  }

  void searchViewModel({
    required String? search,
  }) {
    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final localeKey = appLocalization.getLocaleKey();

    final locale = localeKey.split('_').first;

    var searchViewModel = [
      ...state.searchViewModels,
    ];

    if (search == null || search == '') {
      searchViewModel = [
        ...state.viewModels,
      ];
    }

    searchViewModel = state.viewModels.where(
      (item) {
        return item.data.name[locale]!.toLowerCase().contains(
              search!.toLowerCase(),
            );
      },
    ).toList();

    state = state.copyWith(
      searchViewModels: [
        ...searchViewModel,
      ],
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions}
}
