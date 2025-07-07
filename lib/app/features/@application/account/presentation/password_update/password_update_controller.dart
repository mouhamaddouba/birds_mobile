import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/ref_extensions.dart';
import 'package:bird_matching_app/app/features/models/user.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../auth/providers/auth_service_provider.dart';
import 'ui/account_update_ui_state.dart';

class PasswordUpdateController extends AutoDisposeNotifier<PasswordUpdateUiState> {
  @override
  PasswordUpdateUiState build() {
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

  PasswordUpdateUiState _onInit() => PasswordUpdateUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {}

  Future<void> update({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    var validationMessage = '';

    if (state.currentPassword.isEmpty) {
      validationMessage += '- كلمة المرور الحالية مطلوبة.';
      validationMessage += '\n';
    }

    if (state.newPassword.isEmpty) {
      validationMessage += '- كلمة المرور الجديدة مطلوبة.';
      validationMessage += '\n';
    }

    if (state.confirmNewPassword.isEmpty) {
      validationMessage += '- تأكيد كلمة المرور الجديدة مطلوبة.';
      validationMessage += '\n';
    }

    if (state.newPassword != state.confirmNewPassword) {
      validationMessage += '- كلمة المرور الجديدة غير متطابقة.';
      validationMessage += '\n';
    }

    if (state.newPassword.length < 8) {
      validationMessage += '- كلمة المرور الجديدة يجب ان تكون اكثر من 8 احرف.';
      validationMessage += '\n';
    }

    if (state.confirmNewPassword.length < 8) {
      validationMessage += '- تأكيد كلمة المرور الجديدة يجب ان تكون اكثر من 8 احرف.';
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

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.postFormData(
      url: AppUrls.changePassword,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: FormData.fromMap(
        {
          'current_password': state.currentPassword,
          'new_password': state.newPassword,
          'new_password_confirmation': state.confirmNewPassword,
        },
      ),
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<User>(
          data,
          User.fromJson,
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

        state = PasswordUpdateUiState.defaultObj();

        onSuccess(
          networkResponse.message,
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

  void updateState({
    required PasswordUpdateUiState newState,
  }) {
    state = newState;
  }

  void updatePassword({
    required String value,
  }) {
    if (value == state.currentPassword) {
      return;
    }

    state = state.copyWith(
      currentPassword: value,
    );
  }

  void updateNewPassword({
    required String value,
  }) {
    if (value == state.newPassword) {
      return;
    }

    state = state.copyWith(
      newPassword: value,
    );
  }

  void updateConfirmNewPassword({
    required String value,
  }) {
    if (value == state.confirmNewPassword) {
      return;
    }

    state = state.copyWith(
      confirmNewPassword: value,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
