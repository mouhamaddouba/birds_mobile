import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/data/data_state.dart';
import 'package:bird_matching_app/app/core/error/failures.dart';
import 'package:bird_matching_app/app/core/extensions/ref_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/l10n/providers/app_localizations_provider.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../auth/providers/auth_service_provider.dart';
import '../model/vaccine.dart';
import 'ui/vaccines_ui_state.dart';
import 'view_models/vaccine_view_model.dart';

class VaccinesController extends AutoDisposeNotifier<VaccinesUiState> {
  @override
  VaccinesUiState build() {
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

  VaccinesUiState _onInit() => VaccinesUiState.defaultObj();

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
    getAll(
      onFailure: onFailure,
    );
  }

  // void getAll({
  //   required Future<void> Function(
  //     String message,
  //     DialogTypeEnum dialogTypeEnum,
  //   ) onFailure,
  // }) async {
  //
  //
  //   state = state.copyWith(
  //     isLoading: !state.isPaging,
  //   );
  //
  //   final result = await vaccinesGetAllUseCase.call(
  //     get_all_use_case.Params(
  //       pageSize: state.paging.pageSize,
  //       pageNumber: state.paging.pageNumber,
  //       withPaging: state.paging.withPaging,
  //       search: state.search,
  //     ),
  //   );
  //
  //   result.fold(
  //     (Failure failure) async {
  //       state = state.copyWith(
  //           isLoading: false,
  //           isPaging: false,
  //          );
  //
  //       await onFailure(
  //         failure.message,
  //         DialogTypeEnum.error,
  //       );
  //     },
  //     (DataState<List<Vaccine>> dataState) async {
  //       if (dataState.failure != null) {
  //         await onFailure(
  //           dataState.failure?.message ?? '',
  //           DialogTypeEnum.warning,
  //         );
  //       }
  //
  //       if (dataState is DoneState) {
  //         List<VaccineViewModel> newDataList = [];
  //
  //         if (state.paging.nextPage != -1) {
  //           newDataList = state.viewModels;
  //         }
  //
  //         final newViewModels = <VaccineViewModel>[];
  //
  //         for (final vaccine in dataState.data) {
  //           newViewModels.add(
  //             VaccineViewModel(
  //               data: vaccine,
  //             ),
  //           );
  //         }
  //
  //         newDataList.addAll(
  //           newViewModels,
  //         );
  //
  //         state = state.copyWith(
  //           viewModels: newDataList,
  //           paging: dataState.paging,
  //           isLoading: false,
  //           isPaging: false,
  //         );
  //       }
  //     },
  //   );
  // }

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
      url: AppUrls.vaccineGetAll(
        null,
        null,
        null,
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
        final networkResponse = NetworkResponse.fromJson<Vaccine>(
          data,
          Vaccine.fromJson,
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
          viewModels: networkResponse.dataList!
              .map(
                (element) => VaccineViewModel(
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
      url: AppUrls.deleteVaccine(id),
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



  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
