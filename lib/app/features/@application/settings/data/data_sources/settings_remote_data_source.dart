import 'package:bird_matching_app/app/core/data/remote_data_state.dart';
import 'package:bird_matching_app/app/core/error/exceptions.dart';
import 'package:bird_matching_app/app/core/network/api_caller.dart';
import 'package:bird_matching_app/app/core/network_response/network_response.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/features/@application/auth/application/auth_service.dart';

import '../models/remote/response/settings_general_response_dto.dart';

abstract class SettingsRemoteDataSource {
  Future<RemoteDataState<SettingsGeneralResponseDto>?> general();
}

class SettingsRemoteDataSourceImpl implements SettingsRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  SettingsRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<SettingsGeneralResponseDto>?> general() async {
    RemoteDataState<SettingsGeneralResponseDto>? dataState;

    await apiCaller.post(
      token: '', // await authService.token,
      url: AppUrls.settingsGeneral,
      data: {},
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<SettingsGeneralResponseDto>(
          data,
          SettingsGeneralResponseDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: networkResponse.data!,
          pagedList: networkResponse.paging,
          key: networkResponse.key,
          message: networkResponse.message,
        );
      },
      onError: (String? key, String message) {
        throw ServerException(
          key: key,
          message: message,
        );
      },
    );

    return dataState;
  }
}
