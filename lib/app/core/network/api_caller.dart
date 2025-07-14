import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';
import 'package:bird_matching_app/app/core/log/app_log_utils.dart';
import 'package:bird_matching_app/app/core/network/error_data.dart';

import '../../routing/app_router_provider.dart';
import '../../routing/app_router_routes.dart';
import '../values/constants/app_urls.dart';
import 'enums/app_status_code_enums.dart';
import 'interceptors/app_dio_logger_interceptor.dart';

class ApiCaller {
  static const _tag = '';

  static ApiCaller? _instance;

  final Ref ref;

  late final Dio _dio;

  ApiCaller._({
    required this.ref,
  }) {
    _dio = Dio(
      BaseOptions(
        followRedirects: false,
        validateStatus: (int? status) {
          // return status != null && status >= 200 && status < 300;
          return status != null && status >= 200 && status < 500;
        },
        baseUrl: AppUrls.apiUrl,
        connectTimeout: const Duration(
          seconds: 60,
        ),
        receiveTimeout: const Duration(
          seconds: 60,
        ),
        sendTimeout: const Duration(
          seconds: 60,
        ),
        responseType: ResponseType.json,
        headers: {
          'User-Agent': 'Mozilla/5.0',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      AppDioLoggerInterceptor(),
    );
  }

  static ApiCaller getInstance({
    required Ref ref,
  }) {
    _instance ??= ApiCaller._(
      ref: ref,
    );

    return _instance!;
  }

  Future<void> post({
    required String token,
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic> queryParameters = const {},
    Options? options,
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    Function(int sent, int total)? onSendProgress,
    Function(int sent, int total)? onReceiveProgress,
  }) async =>
      await _call(
        actionCallback: () async {
          final requestOptions = await _getRequestOptions(
            token: token,
            responseType: ResponseType.json,
            options: options,
          );

          return _dio.post(
            url,
            data: data,
            queryParameters: queryParameters,
            options: requestOptions,
            cancelToken: cancelToken,
            onSendProgress: onSendProgress,
            onReceiveProgress: onReceiveProgress,
          );
        },
        onSuccess: onSuccess,
        onError: onError,
      );

  Future<void> postFormData({
    required String url,
    required String token,
    required FormData data,
    Map<String, dynamic> queryParameters = const {},
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    Function(int sent, int total)? onSendProgress,
    Function(int sent, int total)? onReceiveProgress,
  }) async =>
      await _call(
        actionCallback: () async {
          final requestOptions = await _getRequestOptions(
            token: token,
            responseType: ResponseType.json,
          );

          return _dio.post(
            url,
            data: data,
            queryParameters: queryParameters,
            options: requestOptions,
            cancelToken: cancelToken,
            onSendProgress: onSendProgress,
            onReceiveProgress: onReceiveProgress,
          );
        },
        onSuccess: onSuccess,
        onError: onError,
      );

  Future<void> delete({
    required String token,
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic> queryParameters = const {},
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
  }) async =>
      await _call(
        actionCallback: () async {
          final requestOptions = await _getRequestOptions(
            token: token,
            responseType: ResponseType.json,
          );

          return _dio.delete(
            url,
            data: data,
            queryParameters: queryParameters,
            options: requestOptions,
            cancelToken: cancelToken,
          );
        },
        onSuccess: onSuccess,
        onError: onError,
      );

  Future<void> put({
    required String token,
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic> queryParameters = const {},
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    Function(int sent, int total)? onSendProgress,
    Function(int sent, int total)? onReceiveProgress,
  }) async =>
      await _call(
        actionCallback: () async {
          final requestOptions = await _getRequestOptions(
            token: token,
            responseType: ResponseType.json,
          );

          return _dio.put(
            url,
            data: data,
            queryParameters: queryParameters,
            options: requestOptions,
            cancelToken: cancelToken,
            onSendProgress: onSendProgress,
            onReceiveProgress: onReceiveProgress,
          );
        },
        onSuccess: onSuccess,
        onError: onError,
      );

  Future<void> get({
    required String url,
    required String token,
    Map<String, dynamic> data = const {},
    Map<String, dynamic> queryParameters = const {},
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    Function(int sent, int total)? onReceiveProgress,
  }) async =>
      await _call(
        actionCallback: () async {
          final requestOptions = await _getRequestOptions(
            token: token,
            responseType: ResponseType.json,
          );

          return _dio.get(
            url,
            data: data,
            queryParameters: queryParameters,
            options: requestOptions,
            cancelToken: cancelToken,
            onReceiveProgress: onReceiveProgress,
          );
        },
        onSuccess: onSuccess,
        onError: onError,
      );

  Future<void> uploadFile({
    required String token,
    required String url,
    required FormData data,
    Map<String, dynamic> queryParameters = const {},
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    Function(int sent, int total)? onSendProgress,
    Function(int sent, int total)? onReceiveProgress,
  }) async =>
      await _call(
        actionCallback: () async {
          final requestOptions = await _getRequestOptions(
            token: token,
            responseType: ResponseType.json,
            receiveTimeout: const Duration(
              minutes: 10,
            ),
            sentTimeout: const Duration(
              minutes: 10,
            ),
          );

          return _dio.post(
            url,
            data: data,
            queryParameters: queryParameters,
            options: requestOptions,
            cancelToken: cancelToken,
            onSendProgress: onSendProgress,
            onReceiveProgress: onReceiveProgress,
          );
        },
        onSuccess: onSuccess,
        onError: onError,
      );

  ///region Private Functions

  Future<void> _call({
    required Future<Response<dynamic>> Function() actionCallback,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
  }) async {
    try {
      final response = await actionCallback.call();

      final isSuccess = AppStatusCodeEnum.isSuccess(
        code: response.statusCode ?? AppStatusCodeEnum.internalServerError.code,
      );

      if (isSuccess) {
        await onSuccess(
          response.data,
        );

        return;
      }

      _processNot200StatusCode(
        response: response,
        onSuccess: onSuccess,
        onError: onError,
      );
    } on DioException catch (exception, stackTrace) {
      if (exception.response?.statusCode == AppStatusCodeEnum.badRequest.code) {
        final message = _processApiErrors(
          response: exception.response?.data ?? <String, dynamic>{},
        );

        onError(
          null,
          message,
        );

        return;
      }

      _exceptionHandling(
        exception: exception,
        stackTrace: stackTrace,
        onError: onError,
      );

      rethrow;
    } on Exception catch (exception, stackTrace) {
      _exceptionHandling(
        exception: exception,
        stackTrace: stackTrace,
        onError: onError,
      );

      rethrow;
    }
  }

  Future<Options> _getRequestOptions({
    required String token,
    Options? options,
    ResponseType? responseType,
    Duration? receiveTimeout,
    Duration? sentTimeout,
  }) async {
    final authorizationHeaders = <String, dynamic>{};
    if (token.isNotEmpty) {
      authorizationHeaders['Authorization'] = 'Bearer $token';
    }

    final requestOptions = options ?? Options();
    requestOptions.headers = requestOptions.headers ?? {};
    // requestOptions.headers!['culture'] = 'ar-SA';
    requestOptions.headers!.addAll(
      authorizationHeaders,
    );

    if (responseType != null) {
      requestOptions.responseType = responseType;
    }

    if (receiveTimeout != null) {
      requestOptions.receiveTimeout = receiveTimeout;
    }

    if (sentTimeout != null) {
      requestOptions.sendTimeout = sentTimeout;
    }

    return requestOptions;
  }

  void _processNot200StatusCode({
    required final Response<dynamic> response,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
  }) {
    if (response.statusCode != null) {
      final appStatusCodeEnum = AppStatusCodeEnum.from(
        code: response.statusCode!,
      );

      String? key;
      String message = '';

      if (response.data is Map) {
        key = response.data['key'];
        message = response.data['message'] ?? '';
      }

      if (appStatusCodeEnum == AppStatusCodeEnum.unAuthorized) {
        final router = ref.read(
          goRouterProvider,
        );

        try {
          while (router.canPop()) {
            router.pop();
          }
        } catch (exception) {
          AppLogUtils.errorLog(
            message: 'Routing navigating to login failed.',
            exception: exception,
          );
        }

        if (router.state.fullPath != AppRouterEnum.login.path) {
          router.replace(
            AppRouterEnum.login.path,
          );
        }

        return;
      }

      if (appStatusCodeEnum == AppStatusCodeEnum.badRequest) {
        message = _processApiErrors(
          response: response.data,
        );
      } else {
        if (response.data is Map) {
          message = response.data['message'] ?? '';
        }
      }

      if (message.isEmpty) {
        message = appStatusCodeEnum.messageKey;
      }

      message = message.trim();

      message.log(
        tag: _tag,
      );

      onError(
        key,
        message,
        // 'StatusCode ${response.statusCode}: $message',
      );
    }
  }

  void _exceptionHandling({
    required Exception exception,
    required StackTrace stackTrace,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
  }) {
    final exceptionMessage = exception
        .toString()
        .replaceAll(
          RegExp(r'(DioException|Exception)\s*\[.*\]:\s*'),
          '',
        )
        .trim();

    String? key;

    final isDioCondition = exception is DioException;
    var isDataNullCondition = false;
    var isDataMapCondition = false;
    var isDataContainsKeyCondition = false;

    if (isDioCondition) {
      isDataNullCondition = exception.response?.data == null;
      isDataMapCondition = exception.response?.data is Map;

      if (isDataMapCondition) {
        isDataContainsKeyCondition = exception.response?.data['key'] != null;
      }
    }

    if (isDioCondition && !isDataNullCondition && isDataMapCondition && isDataContainsKeyCondition) {
      key = exception.response?.data['key'];
    }

    onError(
      key,
      exceptionMessage,
    );

    AppLogUtils.errorLog(
      message: exception.toString(),
      exception: exception,
      stackTrace: stackTrace,
    );
  }

  String _processApiErrors({
    required Map<String, dynamic> response,
  }) {
    final dataContainsErrorsCondition = response.containsKey(
      'errors',
    );
    final dataContainsMessageCondition = response.containsKey(
      'message',
    );
    if (dataContainsMessageCondition && !dataContainsErrorsCondition) {
      return response['message'] ?? '';
    }

    final errorsJson = jsonEncode(
      response['errors'] ?? [],
    );
    final parsedJson = jsonDecode(
      errorsJson,
    ) as Map<String, dynamic>;

    final errors = parsedJson.entries
        .map<AppError>(
          (entry) => AppError(
            propertyName: entry.key,
            errorMessages: (entry.value as List)
                .map<String>(
                  (element) => element.toString(),
                )
                .toList(),
          ),
        )
        .toList();

    final message = errors.fold(
      '',
      (
        String message,
        AppError appError,
      ) {
        var errorMessages = appError.errorMessages.join(
          '\n- ',
        );

        return '$message${appError.propertyName}:\n- $errorMessages\n\n';
      },
    );

    return message.trim();
  }

  ///endregion Private Functions
}
