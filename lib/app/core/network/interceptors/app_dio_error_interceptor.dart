import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../log/app_log_utils.dart';
import '../../network_response/network_response.dart';
import '../enums/app_status_code_enums.dart';

class AppDioErrorInterceptor extends Interceptor {
  final Ref ref;

  AppDioErrorInterceptor({
    required this.ref,
  });

  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    final statusCode = response.statusCode ?? -1;
    final data = response.data;

    final isOk = AppStatusCodeEnum.isSuccess(
      code: statusCode,
    );

    if (isOk) {
      return handler.next(
        response,
      );
    }

    NetworkResponse? networkResponse;
    if (data is Map<String, dynamic>) {
      networkResponse = NetworkResponse.fromJson(
        data,
        null,
      );
    }

    if (!isOk) {
      return handler.reject(
        DioException(
          requestOptions: response.requestOptions,
          message: networkResponse?.message,
        ),
      );
    }
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) {
    final statusCode = err.response?.statusCode ?? -1;
    final appStatusCodeEnum = AppStatusCodeEnum.from(
      code: statusCode,
    );

    // Cause it is processed in AppDioAuthInterceptor
    //  || appStatusCodeEnum == AppStatusCodeEnum.forbidden
    if (appStatusCodeEnum == AppStatusCodeEnum.unAuthorized) {
      return handler.next(
        err,
      );
    }

    final data = err.response?.data;
    final options = err.requestOptions;
    final requestPath = '${options.baseUrl}${options.path}';

    var isNetworkResponse = false;

    final isDataMap = data is Map<String, dynamic>;
    if (isDataMap) {
      isNetworkResponse = networkResponseRequiredKeys.every(
        (key) => data.containsKey(
          key,
        ),
      );
    }

    NetworkResponse? networkResponse;
    if (isNetworkResponse) {
      networkResponse = NetworkResponse.fromJson(
        data,
        null,
      );
    }

    final requestOptions = err.requestOptions;

    AppLogUtils.errorLog(
      message: 'StatusCode => ${err.response?.statusCode}: (${requestOptions.method} request => ${requestOptions.path})',
    );
    AppLogUtils.errorLog(
      message: '================================================',
    );
    AppLogUtils.errorLog(
      exception: networkResponse == null
          ? err
          : Exception(
              networkResponse.message,
            ),
      message: '${options.method} request => $requestPath',
    );
    AppLogUtils.errorLog(
      message: '================================================',
    );

    var errorMessage = '';

    // First, try to aggressively extract from Laravel's 'errors' map if it's there
    if (data is Map<String, dynamic>) {
      Map<String, dynamic>? errorsMap;

      if (data.containsKey('errors') && data['errors'] is Map<String, dynamic>) {
        errorsMap = data['errors'];
      } else if (data.containsKey('data') && data['data'] is Map<String, dynamic>) {
        final nestedData = data['data'] as Map<String, dynamic>;
        if (nestedData.containsKey('errors') && nestedData['errors'] is Map<String, dynamic>) {
          errorsMap = nestedData['errors'];
        }
      }

      if (errorsMap != null && errorsMap.isNotEmpty) {
        final firstError = errorsMap.values.first;
        if (firstError is List && firstError.isNotEmpty) {
          errorMessage = firstError.first.toString();
        } else if (firstError is String) {
          errorMessage = firstError;
        }
      }
    }

    // Fallbacks if we couldn't find a specific validation field error
    if (errorMessage.isEmpty) {
      errorMessage = networkResponse?.message ?? '';
    }
    if (errorMessage.isEmpty && data is Map<String, dynamic>) {
      errorMessage = (data['message'] as String?) ?? '';
      if (errorMessage.isEmpty) {
        errorMessage = (data['exception'] as String?) ?? '';
      }
    }

    if (errorMessage.isEmpty) {
      errorMessage = 'An unexpected error occurred';
    }

    final error = err.copyWith(
      message: errorMessage,
    );

    AppLogUtils.errorLog(
      message: error.message ?? '',
    );
    AppLogUtils.errorLog(
      message: '================================================',
    );

    return handler.next(
      error,
    );
  }
}
