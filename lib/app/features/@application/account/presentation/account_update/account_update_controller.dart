import 'dart:io';

import 'package:bird_matching_app/l10n/providers/app_localizations_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/ref_extensions.dart';
import 'package:bird_matching_app/app/features/models/user.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../../../global_widgets/app_profile_info_widget.dart';
import '../../../auth/providers/auth_service_provider.dart';
import 'ui/account_update_ui_state.dart';

class AccountUpdateController extends AutoDisposeNotifier<AccountUpdateUiState> {
  @override
  AccountUpdateUiState build() {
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

  AccountUpdateUiState _onInit() => AccountUpdateUiState.defaultObj();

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
  }) async {
    state = state.copyWith(
      userData: await ref
          .read(
            authServiceProvider,
          )
          .user,
    );
  }

  Future<void> update({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final appLocalizations = ref.read(
      appLocalizationsProvider,
    );
    var validationMessage = '';

    if (state.userData?.name == null || state.userData?.name.isEmpty == true) {
      validationMessage += appLocalizations.nameRequired;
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
      url: AppUrls.accountUpdate,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: FormData.fromMap(
        {
          'name': state.userData?.name ?? '',
          'image': state.imageToUpload == null
              ? null
              : await MultipartFile.fromFile(
                  state.imageToUpload!.path,
                  filename: state.imageToUpload!.path
                      .split(
                        '/',
                      )
                      .last,
                ),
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

        state = state.copyWith(
          userData: state.userData?.copyWith(
            name: networkResponse.data?.name ?? '',
            image: networkResponse.data?.image ?? '',
          ),
          clearImageToUpload: true,
        );

        final authService = ref.read(
          authServiceProvider,
        );
        authService.saveAuthUserData(
          authUserData: state.userData!,
        );

        ref.invalidate(
          userProvider,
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
    required AccountUpdateUiState newState,
  }) {
    state = newState;
  }

  void updateImage({
    required File? value,
  }) {
    if (value == state.imageToUpload) {
      return;
    }

    state = state.copyWith(
      imageToUpload: value,
      clearImageToUpload: value == null,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
