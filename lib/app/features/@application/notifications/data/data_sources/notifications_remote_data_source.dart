import 'package:bird_matching_app/app/core/data/remote_data_state.dart';
import 'package:bird_matching_app/app/core/error/exceptions.dart';
import 'package:bird_matching_app/app/core/network/api_caller.dart';
import 'package:bird_matching_app/app/core/network_response/network_response.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';

import '../../../auth/application/auth_service.dart';
import '../models/remote/response/notifications_response_dto.dart';

abstract class NotificationsRemoteDataSource {
  Future<RemoteDataState<List<NotificationsResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String search,
    required bool withDeleted,
    required String topic,
    required String type,
  });

  Future<RemoteDataState<NotificationsResponseDto>?> get({
    required int id,
  });
}

class NotificationsRemoteDataSourceImpl implements NotificationsRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  NotificationsRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<List<NotificationsResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String search,
    required bool withDeleted,
    required String topic,
    required String type,
  }) async {
    RemoteDataState<List<NotificationsResponseDto>>? dataState;

    await apiCaller.post(
      url: AppUrls.notificationsGetAll,
      token: await authService.token,
      data: {},
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<NotificationsResponseDto>(
          data,
          NotificationsResponseDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: networkResponse.dataList ?? [],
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

  @override
  Future<RemoteDataState<NotificationsResponseDto>?> get({
    required int id,
  }) async {
    RemoteDataState<NotificationsResponseDto>? dataState;

    await apiCaller.post(
      token: await authService.token,
      url: AppUrls.notificationsGet(
        id,
      ),
      data: {},
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<NotificationsResponseDto>(
          data,
          NotificationsResponseDto.fromJson,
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
