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
import 'ui/forget_password_ui_state.dart';

class ForgetPasswordController extends AutoDisposeNotifier<ForgetPasswordUiState> {
  @override
  ForgetPasswordUiState build() {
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

  ForgetPasswordUiState _onInit() => ForgetPasswordUiState.defaultObj();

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
    required ForgetPasswordUiState newState,
  }) {
    state = newState;
  }

  void updateEmailForForgetPassword({
    required String phoneNumberOrEmail,
  }) {
    if (phoneNumberOrEmail == state.phoneNumberOrEmail) {
      return;
    }

    state = state.copyWith(
      phoneNumberOrEmail: phoneNumberOrEmail,
    );
  }

  void forgetPassword({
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
      url: AppUrls.forgotPassword,
      token: '',
      data: FormData.fromMap(
        {
          'email': email,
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
