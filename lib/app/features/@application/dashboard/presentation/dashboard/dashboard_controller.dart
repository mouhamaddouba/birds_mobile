import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/parent/parent_model.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/network/api_caller_provider.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network_response/network_response.dart';
import '../../../auth/providers/auth_service_provider.dart';
import '../../../birds/birds/models/bird.dart';
import '../../core/values/enums/dashboard_page_enum.dart';
import 'ui/dashboard_ui_state.dart';

class DashboardController extends AutoDisposeNotifier<DashboardUiState> {
  @override
  DashboardUiState build() {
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

  DashboardUiState _onInit() => DashboardUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events
  Future<void> afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final isEmployee = await ref
        .read(
          authServiceProvider,
        )
        .isEmployee;

    state = state.copyWith(
      currentPageKey: DashboardPageEnum.birds.key,
      isEmployee: isEmployee,
    );

    // getAllColors(
    //   onFailure: onFailure,
    // );
    getAllMarking(
      onFailure: onFailure,
    );
    // getAllParents(
    //   onFailure: onFailure,
    // );
  }

  // Future<void> getAllColors({
  //   required Future<void> Function(
  //     String message,
  //     DialogTypeEnum dialogTypeEnum,
  //   ) onFailure,
  // }) async {
  //   state = state.copyWith(
  //     isLoading: true,
  //   );
  //
  //   final apiCaller = ref.read(
  //     apiCallerProvider,
  //   );
  //   await apiCaller.get(
  //     url: AppUrls.colors,
  //     token: await ref
  //         .read(
  //           authServiceProvider,
  //         )
  //         .token,
  //     data: {},
  //     onSuccess: (
  //       dynamic data,
  //     ) async {
  //       final networkResponse = NetworkResponse.fromJson<ColorModel>(
  //         data,
  //         ColorModel.fromJson,
  //       );
  //
  //       if (!networkResponse.isSuccess) {
  //         state = state.copyWith(
  //           isLoading: false,
  //         );
  //
  //         onFailure(
  //           networkResponse.message,
  //           DialogTypeEnum.error,
  //         );
  //
  //         return;
  //       }
  //
  //       state = state.copyWith(
  //         isLoading: false,
  //         colors: networkResponse.dataList!,
  //       );
  //     },
  //     onError: (
  //       key,
  //       errorMessage,
  //     ) async {
  //       state = state.copyWith(
  //         isLoading: false,
  //       );
  //
  //       onFailure(
  //         errorMessage,
  //         DialogTypeEnum.error,
  //       );
  //     },
  //   );
  // }

  Future<void> getAllMarking({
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
      url: AppUrls.markings,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {},
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<Marking>(
          data,
          Marking.fromJson,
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
          marking: networkResponse.dataList!,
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

  Future<void> getAllParents({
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
      url: AppUrls.parents,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {},
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<ParentModel>(
          data,
          ParentModel.fromJson,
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
          collections: networkResponse.dataList!,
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

  void updateState({
    required DashboardUiState newState,
  }) {
    state = newState;
  }

  void updateCurrentPageKey({
    required String value,
  }) {
    if (value == state.currentPageKey) {
      return;
    }

    state = state.copyWith(
      currentPageKey: value,
    );
  }

  void toFirsPage() {
    final pageKey = DashboardPageEnum.birds.key;
    updateCurrentPageKey(
      value: pageKey,
    );
  }
}

///endregion Events

///region Private functions

///endregion Private functions}
