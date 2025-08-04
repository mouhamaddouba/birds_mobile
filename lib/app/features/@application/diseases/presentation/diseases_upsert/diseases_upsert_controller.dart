import 'package:bird_matching_app/app/core/extensions/ref_extensions.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../../../routing/app_router_utils.dart';
import '../../../auth/providers/auth_service_provider.dart';
import '../../models/disease.dart';
import '../../models/disease_request.dart';
import 'ui/diseases_upsert_ui_state.dart';

class DiseaseUpsertController extends AutoDisposeNotifier<DiseaseUpsertUiState> {
  @override
  DiseaseUpsertUiState build() {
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

  DiseaseUpsertUiState _onInit() => DiseaseUpsertUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required Disease? disease,
    required List<DiseaseType> diseaseTypes,
  }) {
    state = state.copyWith(
      isLoading: disease?.id == null && disease != null ? true : false,
      disease: disease,
      diseaseTypes: diseaseTypes,
      isEditingMode: disease == null,
      clearEditingMode: disease == null,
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
      url: AppUrls.diseaseUpsert,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: DiseaseRequest(
        birdIds: state.birdIds,
        id: state.disease.id,
        diseaseTypeId: state.disease.diseaseTypeId,
        diagnosedAt: state.disease.diagnosedAt?.toIso8601String(),
        symptoms: state.disease.symptoms,
        treatment: state.disease.treatment,
        nextCheckupAt: state.disease.nextCheckupAt?.toIso8601String(),
        notes: state.disease.notes,
      ).toJson(),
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

  void updateDisease({
    required Disease value,
  }) {
    state = state.copyWith(
      disease: value,
    );
  }

  void updateNotes({
    required String? value,
  }) {
    state = state.copyWith(
      disease: state.disease.copyWith(
        notes: value,
      ),
    );
  }

  void updateSymptoms({
    required String? value,
  }) {
    state = state.copyWith(
      disease: state.disease.copyWith(
        symptoms: value,
      ),
    );
  }

  void updateTreatment({
    required String? value,
  }) {
    state = state.copyWith(
      disease: state.disease.copyWith(
        treatment: value,
      ),
    );
  }

  void updateBirdIds({
    required List<int> value,
  }) {
    state = state.copyWith(
      birdIds: value,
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
