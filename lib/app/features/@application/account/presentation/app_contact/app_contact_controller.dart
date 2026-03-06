import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/ref_extensions.dart';
import 'package:birds_mobile/app/core/network_response/network_response.dart';
import 'package:birds_mobile/app/features/@application/auth/providers/auth_service_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/routing/app_router_utils.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'ui/app_contact_ui_state.dart';

class AppContactController extends AutoDisposeNotifier<AppContactUiState> {
  @override
  AppContactUiState build() {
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

  AppContactUiState _onInit() => AppContactUiState.defaultObj();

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
  }) {}

  void send({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final context = AppRouterUtils.router.routerDelegate.navigatorKey.currentContext!;
    var validationMessage = '';

    if (state.message.isEmpty) {
      validationMessage += '- ${context.localization.messageRequired}';
      validationMessage += '\n';
    }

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
      url: AppUrls.sendMessage,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: FormData.fromMap(
        {
          'message': state.message,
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
          message: '',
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

  void updateState({
    required AppContactUiState newState,
  }) {
    state = newState;
  }

  void updateMessage({
    required String value,
  }) {
    if (value == state.message) {
      return;
    }

    state = state.copyWith(
      message: value,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
