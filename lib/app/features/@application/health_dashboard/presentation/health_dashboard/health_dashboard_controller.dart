import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../auth/providers/auth_service_provider.dart';
import '../../models/health_dashboard.dart';
import '../../models/health_info.dart';
import 'ui/health_dashboard_ui_state.dart';

class HealthDashboardController extends AutoDisposeNotifier<HealthDashboardUiState> {
  @override
  HealthDashboardUiState build() {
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

  HealthDashboardUiState _onInit() => HealthDashboardUiState.defaultObj();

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

    getAllInfo(
      onFailure: onFailure,
    );
  }

  void updateState({
    required HealthDashboardUiState newState,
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
      url: AppUrls.healthDashboardGetAll(
        birdId: state.birdId,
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
        final networkResponse = NetworkResponse.fromJson<HealthDashboard>(
          data,
          HealthDashboard.fromJson,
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
          statistics: networkResponse.data?.statistics,
          upcomingVaccines: networkResponse.data?.upcomingVaccines,
          upcomingPreventions: networkResponse.data?.upcomingPreventions,
          activeDiseases: networkResponse.data?.activeDiseases,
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

  Future<void> getAllInfo({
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
      url: AppUrls.healthPredefinedItems(),
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {},
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<HealthInfo>(
          data,
          HealthInfo.fromJson,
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
          healthInfo: networkResponse.data,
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
    getAll(
      onFailure: onFailure,
    );

    getAllInfo(
      onFailure: onFailure,
    );
  }

  void updateBird({
    required Bird? bird,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      bird: bird,
      birdId: bird?.id,
      clearBird: bird == null,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
