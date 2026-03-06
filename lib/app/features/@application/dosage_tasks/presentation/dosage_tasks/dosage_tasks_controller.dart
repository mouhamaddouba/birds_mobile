import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../../../core/extensions/ref_extensions.dart';
import '../../../auth/providers/auth_service_provider.dart';
import '../../domain/models/dosage_task.dart';
import '../../domain/models/dosage_tasks_response.dart';

import 'ui/dosage_tasks_ui_state.dart';
import 'view_models/dosage_task_view_model.dart';

class DosageTasksController extends AutoDisposeNotifier<DosageTasksUiState> {
  @override
  DosageTasksUiState build() {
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

  DosageTasksUiState _onInit() => DosageTasksUiState.defaultObj();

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
      url: AppUrls.dosageTasksGetAll(
        status: state.statusFilter,
        dateFrom: state.dateFrom,
        dateTo: state.dateTo,
        page: state.currentPage,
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
        final networkResponse = NetworkResponse.fromJson<DosageTasksResponse>(
          data,
          DosageTasksResponse.fromJson,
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

        final response = networkResponse.data;

        if (response != null) {
          final viewModels = response.tasks
              .map(
                (task) => DosageTaskViewModel(
                  data: task,
                ),
              )
              .toList();

          state = state.copyWith(
            isLoading: false,
            viewModels: state.isPaging ? [...state.viewModels, ...viewModels] : viewModels,
            stats: response.stats,
            currentPage: response.currentPage,
            lastPage: response.lastPage,
            total: response.total,
            isPaging: false,
          );
        } else {
          state = state.copyWith(
            isLoading: false,
            isPaging: false,
          );
        }
      },
      onError: (
        key,
        errorMessage,
      ) async {
        state = state.copyWith(
          isLoading: false,
          isPaging: false,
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
      currentPage: 1,
      isPaging: false,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void loadNextPage({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    if (state.currentPage >= state.lastPage || state.isPaging) return;

    state = state.copyWith(
      currentPage: state.currentPage + 1,
      isPaging: true,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void updateStatusFilter({
    required String? status,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      statusFilter: status,
      clearStatusFilter: status == null,
      currentPage: 1,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void updateDateFilter({
    String? dateFrom,
    String? dateTo,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      dateFrom: dateFrom,
      clearDateFrom: dateFrom == null,
      dateTo: dateTo,
      clearDateTo: dateTo == null,
      currentPage: 1,
    );

    getAll(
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
      clearStatusFilter: true,
      clearDateFrom: true,
      clearDateTo: true,
      currentPage: 1,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  Future<void> markCompleted({
    required int id,
    String? notes,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    ref.showLoading();
    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.post(
      url: AppUrls.dosageTaskMarkCompleted(id),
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

        if (!networkResponse.isSuccess) {
          ref.hideLoading();
          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );
          return;
        }

        ref.hideLoading();
        onSuccess(
          networkResponse.message,
        );

        refresh(
          onFailure: onFailure,
        );
      },
      onError: (
        key,
        errorMessage,
      ) async {
        ref.hideLoading();
        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> markPending({
    required int id,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    ref.showLoading();
    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.post(
      url: AppUrls.dosageTaskMarkPending(id),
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
          ref.hideLoading();
          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );
          return;
        }

        ref.hideLoading();
        onSuccess(networkResponse.message);

        refresh(onFailure: onFailure);
      },
      onError: (
        key,
        errorMessage,
      ) async {
        ref.hideLoading();
        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> markSkipped({
    required int id,
    String? notes,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    ref.showLoading();
    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.post(
      url: AppUrls.dosageTaskMarkSkipped(id),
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

        if (!networkResponse.isSuccess) {
          ref.hideLoading();
          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );
          return;
        }

        ref.hideLoading();
        onSuccess(networkResponse.message);

        refresh(onFailure: onFailure);
      },
      onError: (
        key,
        errorMessage,
      ) async {
        ref.hideLoading();
        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  ///endregion Events
}
