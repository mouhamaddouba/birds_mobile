import 'package:dio/dio.dart';

import '../../log/app_log_utils.dart';
import '../../values/constants/app_urls.dart';
import '../mock/mock_backend.dart';

/// Answers every API request locally from [MockBackend] when
/// [AppUrls.useMockApi] is on, so the app works while the real server
/// (fanciershub.com) is unreachable. Turn it off with
/// `--dart-define=USE_MOCK_API=false` once the server is back.
class AppDioMockInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!AppUrls.useMockApi) {
      return handler.next(options);
    }

    try {
      final uri = options.uri;
      final apiPath = Uri.parse(AppUrls.apiUrl).path;
      var path = uri.path;
      if (path.startsWith(apiPath)) {
        path = path.substring(apiPath.length);
      }
      while (path.startsWith('/')) {
        path = path.substring(1);
      }

      final query = <String, String>{
        ...uri.queryParameters,
        ...options.queryParameters.map(
          (key, value) => MapEntry(key, '${value ?? ''}'),
        ),
      };

      final reply = await MockBackend.instance.handle(
        method: options.method.toUpperCase(),
        path: path,
        query: query,
        body: _bodyOf(options.data),
      );

      final response = Response<dynamic>(
        requestOptions: options,
        statusCode: reply.statusCode,
        data: reply.data,
      );

      if (reply.statusCode >= 200 && reply.statusCode < 300) {
        return handler.resolve(response, true);
      }

      return handler.reject(
        DioException(
          requestOptions: options,
          response: response,
          type: DioExceptionType.badResponse,
          message: reply.data is Map ? '${(reply.data as Map)['message']}' : null,
        ),
        true,
      );
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        message: 'Mock backend failed for ${options.path}',
        exception: exception,
        stackTrace: stackTrace,
      );
      return handler.reject(
        DioException(
          requestOptions: options,
          error: exception,
          type: DioExceptionType.unknown,
        ),
      );
    }
  }

  Map<String, dynamic> _bodyOf(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data;
    }
    if (data is Map) {
      return data.map((key, value) => MapEntry('$key', value));
    }
    if (data is FormData) {
      final body = <String, dynamic>{};
      void put(String key, dynamic value) {
        final isArrayKey = key.endsWith('[]');
        final existing = body[key];
        if (existing == null) {
          body[key] = isArrayKey ? [value] : value;
        } else if (existing is List) {
          existing.add(value);
        } else {
          body[key] = [existing, value];
        }
      }

      for (final field in data.fields) {
        put(field.key, field.value);
      }
      for (final file in data.files) {
        put(file.key, 'file');
      }
      return body;
    }
    return <String, dynamic>{};
  }
}
