import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/ref_extensions.dart';
import 'package:bird_matching_app/app/core/storage/app_storage.dart';
import 'package:bird_matching_app/app/core/storage/app_storage_provider.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/routing/dashboard_routing.dart';

import '../../../../core/network/api_caller_provider.dart';
import '../../../../core/network_response/network_response.dart';
import '../../../../core/values/constants/app_urls.dart';
import '../core/values/enums/auth_roles_enum.dart';
import '../domain/entities/auth_data.dart';
import '../domain/entities/auth_tokens_data.dart';
import '../domain/entities/auth_user_data.dart';

class AuthService {
  final Ref ref;

  late final AppStorage appStorage;

  AuthService({
    required this.ref,
  }) : appStorage = ref.read(
          appStorageProvider,
        );

  Future<void> saveAuthUserData({
    required AuthUserData authUserData,
  }) async {
    await saveIsLoggedIn(
      value: true,
    );

    return appStorage.writeSecure(
      key: AppStorageKeys.authUserData,
      value: authUserData.toJson(),
    );
  }

  Future<void> saveTokens({
    required AuthTokensData tokens,
  }) async {
    await saveToken(
      token: tokens.token,
    );
  }

  Future<void> saveToken({
    required String token,
  }) async {
    await appStorage.writeSecure(
      key: AppStorageKeys.token,
      value: token,
    );
  }

  Future<void> saveRefreshToken({
    required String refreshToken,
  }) async {
    await appStorage.writeSecure(
      key: AppStorageKeys.refreshToken,
      value: refreshToken,
    );
  }

  Future<void> saveIsLoggedIn({
    required bool value,
  }) async {
    return appStorage.write(
      key: AppStorageKeys.isLoggedIn,
      value: value,
    );
  }

  Future<void> updateUser({
    required String name,
    required String? image,
  }) async {
    var currentAuthUserData = await _authData;
    currentAuthUserData = currentAuthUserData?.copyWith(
      name: name,
      image: image,
      clearImage: image == null,
    );

    return appStorage.writeSecure(
      key: AppStorageKeys.authUserData,
      value: currentAuthUserData?.toJson(),
    );
  }

  Future<AuthUserData?> get _authData async {
    final encodedData = await appStorage.readSecure<Map<String, dynamic>?>(
      key: AppStorageKeys.authUserData,
      defaultValue: null,
    );

    if (encodedData == null) {
      return null;
    }

    return AuthUserData.fromJson(
      encodedData,
    );
  }

  Future<AuthUserData?> get user async {
    final authUserData = await _authData;
    return authUserData;
  }

  Future<int> get id async => (await user)?.id ?? -1;

  Future<String> get name async => (await user)?.name ?? '';

  Future<String> get email async => (await user)?.email ?? '';

  Future<String> get token async => appStorage.readSecure(
        key: AppStorageKeys.token,
        defaultValue: '',
      );

  Future<String> get refreshToken async => appStorage.readSecure(
        key: AppStorageKeys.refreshToken,
        defaultValue: '',
      );

  bool get isLoggedIn => appStorage.read(
        key: AppStorageKeys.isLoggedIn,
        defaultValue: false,
      );

  Future<AuthUserData?> getAuthUserData() async => await _authData;

  Future<String?> afterLoggedIn({
    required AuthData authData,
  }) async {
    await saveAuthUserData(
      authUserData: authData.user,
    );

    await saveTokens(
      tokens: authData.tokens,
    );

    return null;
  }

  Future<void> logout({
    required void Function() onSuccess,
    required void Function(
      String message,
    ) onFailure,
  }) async {
    ref.showLoading();

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.post(
      url: AppUrls.logout,
      token: await token,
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

          onFailure(
            networkResponse.message,
          );

          return;
        }

        await appStorage.removeAll();
        await appStorage.removeAllSecure();

        ref.hideLoading();
        ref.dashboardToLogin();

        onSuccess();
      },
      onError: (
        key,
        errorMessage,
      ) async {
        // FIXME: Till api is fixed
        ref.hideLoading();
        ref.dashboardToLogin();

        onFailure(
          errorMessage,
        );
      },
    );
  }

  Future<String> get role async => (await user)?.role ?? '';

  Future<bool> get isManager async => (await role) == AuthRolesEnum.manager.key;

  Future<bool> get isEmployee async => (await role) == AuthRolesEnum.employee.key;

  Future<bool> get canOrder async => AuthRolesEnum.canOrder.contains(
        (await role),
      );
}
