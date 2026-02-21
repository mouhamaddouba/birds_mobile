import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../auth/providers/auth_service_provider.dart';
import '../../domain/models/dosage_task.dart';

import 'ui/dosage_task_details_ui_state.dart';

class DosageTaskDetailsController extends AutoDisposeFamilyNotifier<DosageTaskDetailsUiState, int> {
  @override
  DosageTaskDetailsUiState build(int arg) {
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

  DosageTaskDetailsUiState _onInit() => DosageTaskDetailsUiState.defaultObj();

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
    getTask(
      onFailure: onFailure,
    );
  }

  Future<void> getTask({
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
      url: AppUrls.dosageTaskGet(arg),
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {},
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<DosageTask>(
          data,
          DosageTask.fromJson,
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

        if (networkResponse.data != null) {
          state = state.copyWith(
            isLoading: false,
            task: networkResponse.data,
          );
        } else {
          state = state.copyWith(
            isLoading: false,
          );
        }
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

  Future<void> markCompleted({
    String? notes,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    state = state.copyWith(
      isStatusChanging: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    await apiCaller.post(
      url: AppUrls.dosageTaskMarkCompleted(arg),
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {
        if (notes != null) 'notes': notes,
      },
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<DosageTask>(
          data,
          DosageTask.fromJson,
        );

        state = state.copyWith(
          isStatusChanging: false,
        );

        if (!networkResponse.isSuccess) {
          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );
          return;
        }

        onSuccess(networkResponse.message);

        getTask(onFailure: onFailure);
      },
      onError: (
        key,
        errorMessage,
      ) async {
        state = state.copyWith(
          isStatusChanging: false,
        );

        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> markPending({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    state = state.copyWith(
      isStatusChanging: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    await apiCaller.post(
      url: AppUrls.dosageTaskMarkPending(arg),
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {},
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<DosageTask>(
          data,
          DosageTask.fromJson,
        );

        state = state.copyWith(
          isStatusChanging: false,
        );

        if (!networkResponse.isSuccess) {
          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );
          return;
        }

        onSuccess(networkResponse.message);

        getTask(onFailure: onFailure);
      },
      onError: (
        key,
        errorMessage,
      ) async {
        state = state.copyWith(
          isStatusChanging: false,
        );

        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> markSkipped({
    String? notes,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    state = state.copyWith(
      isStatusChanging: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    await apiCaller.post(
      url: AppUrls.dosageTaskMarkSkipped(arg),
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {
        if (notes != null) 'notes': notes,
      },
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<DosageTask>(
          data,
          DosageTask.fromJson,
        );

        state = state.copyWith(
          isStatusChanging: false,
        );

        if (!networkResponse.isSuccess) {
          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );
          return;
        }

        onSuccess(networkResponse.message);

        getTask(onFailure: onFailure);
      },
      onError: (
        key,
        errorMessage,
      ) async {
        state = state.copyWith(
          isStatusChanging: false,
        );

        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  ///endregion Events
}
