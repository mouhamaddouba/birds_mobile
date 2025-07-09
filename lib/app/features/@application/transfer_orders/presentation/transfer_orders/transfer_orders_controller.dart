import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/ref_extensions.dart';
import 'package:bird_matching_app/app/core/network/api_caller_provider.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/features/@application/orders/enums/order_status_enum.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network_response/network_response.dart';
import '../../../../models/transfer_order..dart';
import '../../../auth/providers/auth_service_provider.dart';
import 'ui/transfer_orders_ui_state.dart';

class TransferOrdersController extends AutoDisposeNotifier<TransferOrdersUiState> {
  @override
  TransferOrdersUiState build() {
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

  TransferOrdersUiState _onInit() => TransferOrdersUiState.defaultObj();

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
  }) async {
    final isEmployee = await ref
        .read(
          authServiceProvider,
        )
        .isEmployee;

    state = state.copyWith(
      isLoading: isEmployee,
      isEmployee: isEmployee,
      filterStatus: isEmployee ? OrderStatusEnum.pending.code : newStep01FilterStatus,
    );

    if (isEmployee) {
      getAll(
        onFailure: onFailure,
      );
    }
  }

  void updateState({
    required TransferOrdersUiState newState,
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
      isLoading: false,
    );

    if (state.filterStatus == newStep01FilterStatus || state.filterStatus == newStep02FilterStatus) {
      return;
    }

    final url = AppUrls.transferOrders(
      state.isEmployee ? state.filterStatus == OrderStatusEnum.pending.code : null,
    );

    state = state.copyWith(
      isLoading: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.post(
      url: url,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {},
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<TransferOrder>(
          data,
          TransferOrder.fromJson,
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
          transferOrders: networkResponse.dataList!,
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

  Future<void> changeStatus({
    required int id,
    required String status,
    required Future<void> Function(
      String statusCode,
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    ref.showLoading();

    // state = state.copyWith(
    //   isLoading: true,
    // );

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.post(
      url: AppUrls.transferOrdersChangeStatus(
        id,
        status,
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

        // state = state.copyWith(
        //   isLoading: false,
        // );

        onSuccess(
          data['data']?['statusTitle'] ?? '',
          networkResponse.message,
        );

        getAll(
          onFailure: onFailure,
        );
      },
      onError: (
        key,
        errorMessage,
      ) async {
        ref.hideLoading();

        // state = state.copyWith(
        //   isLoading: false,
        // );

        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> insert({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    var validationMessage = '';

    if (state.filterStatus == newStep01FilterStatus && state.newTransferOrder.sourceMarking.id == 0) {
      validationMessage += '- الفرع المتواجد فيه الأثاث مطلوب.';
      validationMessage += '\n';
    }

    if (state.filterStatus == newStep01FilterStatus && state.newTransferOrder.type.isEmpty) {
      validationMessage += '- نوع التحويل مطلوب.';
      validationMessage += '\n';
    }

    if (state.filterStatus == newStep01FilterStatus && state.newTransferOrder.description.isEmpty) {
      validationMessage += '- الوصف مطلوب.';
      validationMessage += '\n';
    }

    if (state.filterStatus == newStep02FilterStatus && state.newTransferOrder.colorId == null && state.newTransferOrder.markingId == null) {
      validationMessage += '- المستودع أو الفرع المتوجه إليه مطلوب.';
      validationMessage += '\n';
    }

    if (validationMessage.isNotEmpty) {
      await onFailure(
        validationMessage.trim(),
        DialogTypeEnum.warning,
      );

      return;
    }

    if (state.filterStatus == newStep01FilterStatus) {
      state = state.copyWith(
        filterStatus: newStep02FilterStatus,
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
      url: AppUrls.transferOrdersInsert,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: FormData.fromMap(
        {
          'branchId': state.newTransferOrder.markingId,
          'repoId': state.newTransferOrder.colorId,
          'sourceBranch': state.newTransferOrder.sourceMarking.id,
          'description': state.newTransferOrder.description,
          'type': state.newTransferOrder.type,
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

        state = state.copyWith(
          // isLoading: false,
          newTransferOrder: TransferOrder.defaultObj(),
        );

        onSuccess(
          networkResponse.message,
        );
      },
      onError: (
        key,
        errorMessage,
      ) async {
        ref.hideLoading();

        // state = state.copyWith(
        //   isLoading: false,
        // );

        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> makeAnAction({
    required int orderId,
    required bool isAccept,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    ref.showLoading();

    state = state.copyWith(
      isLoading: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.post(
      url: isAccept
          ? AppUrls.transferOrdersAccept(
              orderId,
            )
          : AppUrls.transferOrdersReject(
              orderId,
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
        final networkResponse = NetworkResponse.fromJson(
          data,
          null,
        );

        if (!networkResponse.isSuccess) {
          ref.hideLoading();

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

        state = state.copyWith(
          isLoading: false,
        );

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

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
