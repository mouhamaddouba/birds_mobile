import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'widgets/splash_murmuration_widget.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/log/app_log_utils.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/features/@application/auth/providers/auth_next_step_service_provider.dart';
import 'package:birds_mobile/app/features/@application/splash/presentation/splash/routing/splash_routing.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

import '../../../../../core/error/failures.dart';
import '../../../settings/providers/settings_service_provider.dart';
import 'ui/splash_ui_state.dart';

class SplashController extends AutoDisposeNotifier<SplashUiState> {
  @override
  SplashUiState build() {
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

  SplashUiState _onInit() => SplashUiState.defaultObj();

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
    _registerErrorHandlers();

    // Let the opening scene play before moving on.
    final sceneEnd = Future<void>.delayed(
      SplashMurmurationWidget.duration,
    );

    ///region Settings

    // final settingsService = ref.read(
    //   settingsServiceProvider,
    // );
    // await settingsService.prepareGeneral(
    //   onFailure: (Failure failure) async {},
    //   onSuccess: () async {},
    // );

    ///endregion Settings

    // ref.router.goNamed(
    //   AppRouterEnum.login.name,
    // );
    // return;

    final authNextStepService = ref.read(
      authNextStepServiceProvider,
    );
    await sceneEnd;

    await authNextStepService.process(
      onSuccess: () async {
        ref.splashToDashboard();
      },
      onFailure: (String message) async {
        state = state.copyWith(
          isLoading: false,
        );

        onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
  }

  void updateState({
    required SplashUiState newState,
  }) {
    state = newState;
  }

  ///endregion Events

  ///region Private functions

  void _registerErrorHandlers() {
    FlutterError.onError = (
      FlutterErrorDetails errorDetails,
    ) {
      FlutterError.presentError(
        errorDetails,
      );

      AppLogUtils.errorLog(
        exception: errorDetails.exception,
      );
    };

    PlatformDispatcher.instance.onError = (
      Object error,
      StackTrace stackTrace,
    ) {
      AppLogUtils.errorLog(
        exception: error,
        message: error.toString(),
        stackTrace: stackTrace,
      );

      return false;
    };

    ErrorWidget.builder = (
      FlutterErrorDetails details,
    ) {
      return Material(
        color: AppColors.red01,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(
            AppDimensions.marginOrPadding16,
          ),
          child: AppTextWidget(
            details.toString(),
            textColor: AppColors.white01,
            textDirection: TextDirection.ltr,
          ),
        ),
      );
    };
  }

  ///endregion Private functions
}
