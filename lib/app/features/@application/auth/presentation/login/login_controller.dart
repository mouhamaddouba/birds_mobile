import 'package:birds_mobile/app/features/@application/auth/presentation/login/routing/login_routing.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/network/api_caller_provider.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/auth/data/models/remote/auth_dto.dart';
import 'package:birds_mobile/app/features/@application/auth/domain/entities/mappers/auth_mappers.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network_response/network_response.dart';
import '../../../auth/providers/auth_next_step_service_provider.dart';
import '../../../auth/providers/auth_service_provider.dart';
import 'package:birds_mobile/app/routing/app_router_utils.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'ui/login_ui_state.dart';

class LoginController extends AutoDisposeNotifier<LoginUiState> {
  @override
  LoginUiState build() {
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

  LoginUiState _onInit() => LoginUiState.defaultObj();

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

  void updateState({
    required LoginUiState newState,
  }) {
    state = newState;
  }

  void updatePhoneNumberOrEmail({
    required String phoneNumberOrEmail,
  }) {
    if (phoneNumberOrEmail == state.phoneNumberOrEmail) {
      return;
    }

    state = state.copyWith(
      phoneNumberOrEmail: phoneNumberOrEmail,
    );
  }

  void updatePassword({
    required String password,
  }) {
    if (password == state.password) {
      return;
    }

    state = state.copyWith(
      password: password,
    );
  }

  void isEnabledPasswordVisibility() {
    state = state.copyWith(
      isPasswordShown: !state.isPasswordShown,
    );
  }

  void login({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final byEmail = state.phoneNumberOrEmail.contains(
      '@',
    );

    final context = AppRouterUtils.router.routerDelegate.navigatorKey.currentContext!;
    var validationMessage = '';

    if (state.phoneNumberOrEmail.isEmpty) {
      validationMessage += '- ${context.localization.emailRequired}';
      validationMessage += '\n';
    }

    if (state.password.isEmpty) {
      validationMessage += '- ${context.localization.passwordRequired}';
      validationMessage += '\n';
    }

    if (validationMessage.isNotEmpty) {
      await onFailure(
        validationMessage.trim(),
        DialogTypeEnum.warning,
      );

      return;
    }

    final email = byEmail ? state.phoneNumberOrEmail : '';
    // final phoneNumber = !byEmail ? '${state.phoneNumberOrEmail.countryCode}${state.phoneNumberOrEmail}' : '';

    state = state.copyWith(
      isLoading: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.postFormData(
      url: AppUrls.login,
      token: '',
      data: FormData.fromMap(
        {
          'email': email,
          'password': state.password,
        },
      ),
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<AuthDto>(
          data,
          AuthDto.fromJson,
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

        // ref.toDashboard();

        final authService = ref.read(
          authServiceProvider,
        );
        await authService.afterLoggedIn(
          authData: networkResponse.data!.toDomain,
        );

        final authNextStepService = ref.read(
          authNextStepServiceProvider,
        );
        await authNextStepService.process(
          onSuccess: () async {
            ref.toDashboard();
          },
          onFailure: (
            String message,
          ) async {
            state = state.copyWith(
              isLoading: false,
            );

            onFailure(
              message,
              DialogTypeEnum.error,
            );
          },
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

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
