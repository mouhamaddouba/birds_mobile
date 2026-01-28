import 'package:birds_mobile/app/core/extensions/ref_extensions.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../../../routing/app_router_utils.dart';
import '../../../auth/providers/auth_service_provider.dart';
import '../../../birds/birds/models/bird.dart';
import '../../domain/entities/mappers/vaccine_mappers.dart';
import '../model/vaccine.dart';
import 'ui/vaccine_upsert_ui_state.dart';

class VaccineUpsertController extends AutoDisposeNotifier<VaccineUpsertUiState> {
  @override
  VaccineUpsertUiState build() {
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

  VaccineUpsertUiState _onInit() => VaccineUpsertUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required Vaccine? vaccine,
    required List<VaccineType>? vaccineTypes,
  }) {
    // Initialize birds list if editing existing vaccine
    final initialBirds = vaccine?.bird != null ? [vaccine!.bird!] : <Bird>[];
    
    state = state.copyWith(
      isLoading: vaccine?.id == null && vaccine != null ? true : false,
      vaccine: vaccine,
      vaccineTypes: vaccineTypes,
      isEditingMode: vaccine == null,
      clearEditingMode: vaccine == null,
      birds: initialBirds,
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
      url: AppUrls.vaccineUpsert,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: state.vaccine
          .toDto(
            birdIds: state.birds
                .map(
                  (e) => e.id,
                )
                .toList(),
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
          state = state.copyWith(
            isLoading: false,
          );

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
        ref.hideLoading();

        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  void updateVaccine({
    required Vaccine value,
  }) {
    state = state.copyWith(
      vaccine: value,
    );
  }

  void updateBirdIds({
    required List<Bird> value,
  }) {
    state = state.copyWith(
      birds: value,
    );
  }

  void updateNotes({
    required String? value,
  }) {
    state = state.copyWith(
      vaccine: state.vaccine.copyWith(
        notes: value,
      ),
    );
  }

  void updateFrequency({
    required String? value,
  }) {
    state = state.copyWith(
      vaccine: state.vaccine.copyWith(
        frequency: value,
      ),
    );
  }

  void updateEndDate({
    required DateTime? value,
  }) {
    state = state.copyWith(
      vaccine: state.vaccine.copyWith(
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
