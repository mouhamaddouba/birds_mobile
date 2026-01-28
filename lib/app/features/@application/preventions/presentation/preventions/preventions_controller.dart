import 'package:birds_mobile/app/features/@application/preventions/presentation/preventions/view_models/prevention_view_model.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../auth/providers/auth_service_provider.dart';
import '../../../birds/birds/models/bird.dart';
import '../../data/models/remote/response/prevention_grouped_response_dto.dart';
import '../../domain/entities/mappers/prevention_mappers.dart';

import 'ui/preventions_ui_state.dart';

class PreventionsController extends AutoDisposeNotifier<PreventionsUiState> {
  @override
  PreventionsUiState build() {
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

  PreventionsUiState _onInit() => PreventionsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events
  void afterViewReady({
    required Bird? bird,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      bird: bird,
      birdIdFilter: bird?.id,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void updateState({
    required PreventionsUiState newState,
  }) {
    state = newState;
  }

  Future<void> getAll({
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
      url: AppUrls.preventionsGetAll(
        null,
        null,
        state.birdIdFilter,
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
        final networkResponse = NetworkResponse.fromJson<PreventionGroupedResponseDto>(
          data,
          PreventionGroupedResponseDto.fromJson,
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

        // Store both grouped data and flat domain list
        final groupedData = networkResponse.dataList;
        final flatList = groupedData.toDomain();

        state = state.copyWith(
          isLoading: false,
          groupedData: groupedData,
          viewModels: flatList
              .map(
                (element) => PreventionViewModel(
                  data: element,
                ),
              )
              .toList(),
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
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      isPaging: false,
    );

    getAll(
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
      url: AppUrls.deletePrevention(
        id,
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

        getAll(onFailure: onFailure);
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

  void updateBirdFilter({
    required int? birdId,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      birdIdFilter: birdId,
      clearBirdIdFilter: birdId == null,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void toggleTypeExpansion(String typeId) {
    final expanded = Set<String>.from(state.expandedTypeIds);
    if (expanded.contains(typeId)) {
      expanded.remove(typeId);
    } else {
      expanded.add(typeId);
    }
    state = state.copyWith(expandedTypeIds: expanded);
  }

  void toggleAdminDateExpansion(String key) {
    final expanded = Set<String>.from(state.expandedAdminDates);
    if (expanded.contains(key)) {
      expanded.remove(key);
    } else {
      expanded.add(key);
    }
    state = state.copyWith(expandedAdminDates: expanded);
  }

  void toggleNextDueDateExpansion(String key) {
    final expanded = Set<String>.from(state.expandedNextDueDates);
    if (expanded.contains(key)) {
      expanded.remove(key);
    } else {
      expanded.add(key);
    }
    state = state.copyWith(expandedNextDueDates: expanded);
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
