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

    var errorMessage = networkResponse?.message ?? (data is Map<String, dynamic> ? data['exception'] : null);
    errorMessage ??= 'An unexpected error occurred';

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
