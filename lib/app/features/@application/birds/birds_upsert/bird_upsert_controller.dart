import 'dart:io';
import 'package:birds_mobile/app/core/network/api_caller_provider.dart';
import 'package:birds_mobile/app/core/network_response/network_response.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/auth/providers/auth_service_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:birds_mobile/app/routing/app_router_utils.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'ui/bird_upsert_ui_state.dart';

class BirdUpsertController extends AutoDisposeNotifier<BirdUpsertUiState> {
  @override
  BirdUpsertUiState build() {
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

  BirdUpsertUiState _onInit() => BirdUpsertUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required int? id,
    required bool isFoster,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      isLoading: id == null ? false : true,
      isEditingMode: id != null ? false : true,
      isFoster: isFoster,
      bird: state.bird.copyWith(
        isFoster: isFoster,
      ),
      id: id,
    );

    if (id != null) {
      get(
        onFailure: onFailure,
      );
    }
  }

  Future<void> get({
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
      url: AppUrls.birdsGet(
        state.id,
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
        final networkResponse = NetworkResponse.fromJson<Bird>(
          data,
          Bird.fromJson,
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
          bird: networkResponse.data,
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

    state = state.copyWith(
      isLoading: true,
    );

    final requestBird = <String, dynamic>{
      'id': state.id,
      'hatch_year': state.bird.hatchYear,
      'ring_number': state.bird.ringNumber,
      'sex': state.bird.sex,
      'color_id': state.bird.colorId,
      'color_modifier_id': state.bird.colorModifierId,
      'status': state.bird.status,
      'remarks': state.bird.remarks,
      'markings[]': state.bird.markings
          .map(
            (e) => e.id,
          )
          .toList(),
      'patterns[]': state.bird.patterns
          .map(
            (e) => e.id,
          )
          .toList(),
      'deleted_images[]': state.deletedImagesIds,
      'images[]': state.imagesToUpload.map(
        (element) {
          return MultipartFile.fromFileSync(
            element.path,
            filename: element.path
                .split(
                  '/',
                )
                .last,
          );
        },
      ).toList(),
      'primary_image': state.bird.primaryImage,
      'sire_id': state.bird.sireId,
      'dam_id': state.bird.damId,
      'is_foster': state.bird.isFoster == true ? 1 : 0,
      'cage_number': state.bird.cageNumber,
    };

    final requestFoster = <String, dynamic>{
      'id': state.id,
      'cage_number': state.bird.cageNumber,
      'color_id': state.bird.colorId,
      'status': state.bird.status,
      'male_ring_number': state.bird.maleRingNumber,
      'hen_ring_number': state.bird.henRingNumber,
      'remarks': state.bird.remarks,
      'is_foster': state.bird.isFoster == true ? 1 : 0,
    };

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.postFormData(
      url: AppUrls.postBird,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: FormData.fromMap(
        state.isFoster ? requestFoster : requestBird,
      ),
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

        state = state.copyWith(
          isLoading: false,
        );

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

  void updateState({
    required BirdUpsertUiState newState,
  }) {
    state = newState;
  }

  void updateImages({
    required File value,
  }) {
    state = state.copyWith(
      imagesToUpload: [
        ...state.imagesToUpload
          ..add(
            value,
          ),
      ],
    );
  }

  void deleteNewImage({
    required int index,
  }) {
    state = state.copyWith(
      imagesToUpload: [
        ...state.imagesToUpload
          ..removeAt(
            index,
          ),
      ],
    );
  }

  void deleteExistingImage({
    required int id,
  }) {
    state = state.copyWith(
      deletedImagesIds: [
        ...state.deletedImagesIds,
        id,
      ],
      bird: state.bird.copyWith(
        images: state.bird.images
            .where(
              (element) => element.id != id,
            )
            .toList(),
      ),
    );
  }

  // Deprecated: usage should be replaced by deleteNewImage
  void deleteImage({
    required int index,
  }) {
    deleteNewImage(index: index);
  }

  void updateBird({
    required Bird value,
  }) {
    state = state.copyWith(
      bird: value,
    );
  }

  void setPrimaryImage({
    required Image image,
  }) {
    // 1. Update the primary image field
    // 2. Update the images list to reflect the change in is_primary flag
    final updatedImages = state.bird.images.map(
      (element) {
        return element.copyWith(
          isPrimary: element.id == image.id,
        );
      },
    ).toList();

    state = state.copyWith(
      bird: state.bird.copyWith(
        primaryImage: image,
        images: updatedImages,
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
