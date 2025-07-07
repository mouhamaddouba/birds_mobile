import 'dart:io';

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/ref_extensions.dart';
import 'package:bird_matching_app/app/features/models/order.dart';
import 'package:bird_matching_app/app/features/models/product.dart';
import 'package:bird_matching_app/app/features/models/transfer_order..dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../auth/providers/auth_service_provider.dart';
import 'ui/product_upsert_ui_state.dart';

class ProductUpsertController extends AutoDisposeNotifier<ProductUpsertUiState> {
  @override
  ProductUpsertUiState build() {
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

  ProductUpsertUiState _onInit() => ProductUpsertUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required Product? product,
    required Order? order,
    required TransferOrder? transferOrder,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      product: product,
      order: order,
      transferOrder: transferOrder,
      isLoading: false,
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

    if (state.product.repoId == null && state.product.branchId == null) {
      validationMessage += '- المستودع أو الفرع مطلوب.';
      validationMessage += '\n';
    }

    if (state.product.collectionId == null) {
      validationMessage += '- النوع مطلوب.';
      validationMessage += '\n';
    }

    if (state.product.name.isEmpty) {
      validationMessage += '- الاسم مطلوب.';
      validationMessage += '\n';
    }

    if (state.product.code.isEmpty) {
      validationMessage += '- الكود مطلوب.';
      validationMessage += '\n';
    }

    // if (state.product.color.isEmpty) {
    //   validationMessage += '- اللون مطلوب.';
    //   validationMessage += '\n';
    // }

    if (state.product.count.toString().isEmpty) {
      validationMessage += '- العدد مطلوب.';
      validationMessage += '\n';
    }

    // if (state.product.description.isEmpty) {
    //   validationMessage += '- الوصف مطلوب.';
    //   validationMessage += '\n';
    // }

    if (validationMessage.isNotEmpty) {
      await onFailure(
        validationMessage.trim(),
        DialogTypeEnum.warning,
      );

      return;
    }

    ref.showLoading();

    // state = state.copyWith(
    //   isLoading: true,
    // );

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.postFormData(
      url: AppUrls.productsUpsert,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: FormData.fromMap(
        {
          'id': state.product.id,
          'repoId': state.product.repoId ?? state.transferOrder?.repoId,
          'branchId': state.product.branchId ?? state.transferOrder?.branchId,
          'collectionId': state.product.collectionId,
          'name': state.product.name,
          'code': state.product.code,
          'color': state.product.color,
          'count': state.product.count,
          'description': state.product.description,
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
          ).toList()
        },
      ),
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson(
          data,
          null,
        );

        if (!networkResponse.isSuccess) {
          ref.hideLoading();

          // state = state.copyWith(
          //   isLoading: false,
          // );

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
      },
      onError: (
        key,
        errorMessage,
      ) async {
        ref.hideLoading();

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
    required ProductUpsertUiState newState,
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

  void deleteImage({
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

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
