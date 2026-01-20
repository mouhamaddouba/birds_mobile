import 'package:birds_mobile/app/core/extensions/ref_extensions.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../../../routing/app_router_utils.dart';
import '../../../auth/providers/auth_service_provider.dart';
import '../../domain/entities/mappers/prevention_mappers.dart';
import '../../models/prevention.dart';
import 'ui/prevention_upsert_ui_state.dart';

class PreventionUpsertController extends AutoDisposeNotifier<PreventionUpsertUiState> {
  @override
  PreventionUpsertUiState build() {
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

  PreventionUpsertUiState _onInit() => PreventionUpsertUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required Prevention? prevention,
    required List<PreventionType> preventionTypes,
  }) {
    state = state.copyWith(
      prevention: prevention,
      preventionTypes: preventionTypes,
      isLoading: prevention?.id == null && prevention != null ? true : false,
      isEditingMode: prevention == null,
      clearEditingMode: prevention == null,
    );
  }

  Future<void> upsert({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    var validationMessage = '';

    if (validationMessage.isNotEmpty) {
      await onFailure(
        validationMessage.trim(),
        DialogTypeEnum.warning,
      );

      return;
    }

    ref.showLoading();

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.post(
      url: AppUrls.preventionUpsert,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: state.prevention
          .toDto(
            birdIds: state.birdIds,
          )
          .toJson(),
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson(
          data,
          null,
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

        AppRouterUtils.router.pop();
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

  void updatePrevention({
    required Prevention value,
  }) {
    state = state.copyWith(
      prevention: value,
    );
  }

  void updateBirdIds({
    required List<int> value,
  }) {
    state = state.copyWith(
      birdIds: value,
    );
  }

  void updateDosage({
    required String value,
  }) {
    state = state.copyWith(
      prevention: state.prevention.copyWith(
        dosage: value,
      ),
    );
  }

  void updateFrequency({
    required String? value,
  }) {
    state = state.copyWith(
      prevention: state.prevention.copyWith(
        frequency: value,
      ),
    );
  }

  void updateEndDate({
    required DateTime? value,
  }) {
    state = state.copyWith(
      prevention: state.prevention.copyWith(
        endDate: value,
        clearEndDate: value == null,
      ),
    );
  }

  void toggleIsEditingMode() {
    state = state.copyWith(
      isEditingMode: !state.isEditingMode,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
