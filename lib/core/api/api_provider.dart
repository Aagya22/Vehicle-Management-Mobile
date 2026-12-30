import 'package:flutter/foundation.dart';
import 'package:sawari/core/api/mock_auth_interceptor.dart';
import 'package:sawari/features/auth/services/auth_session_sync.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:sawari/core/utils/log.dart';
import 'package:sawari/core/config/config.dart';
import 'package:dio/dio.dart';
import 'package:sawari/core/navigation/app_navigator.dart';

class ApiProvider {
  ApiProvider({required String baseUrl})
    : dio = Dio(_options(baseUrl)),
      plain = Dio(_options(baseUrl)) {
    if (kDebugMode) {
      // Bodies and headers stay off so passwords and tokens are never logged.
      for (final client in [dio, plain]) {
        client.interceptors.add(
          TalkerDioLogger(
            talker: talker,
            settings: const TalkerDioLoggerSettings(
              printRequestData: false,
              printResponseData: false,
            ),
          ),
        );
      }
    }
    if (useMocks) plain.interceptors.add(MockAuthInterceptor());
    dio.interceptors.add(
      QueuedInterceptorsWrapper(onRequest: _onRequest, onError: _onError),
    );
  }

  /// Authenticated client: adds the token and refreshes it on 401.
  final Dio dio;

  /// No interceptors: login, register, refresh, logout and retries.
  final Dio plain;

  static BaseOptions _options(String baseUrl) => BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 15),
  );

  void _onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = AuthSessionSync.repository?.accessToken;
    if (token != null) options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  Future<void> _onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    final repo = AuthSessionSync.repository;
    if (error.response?.statusCode != 401 ||
        repo == null ||
        AuthSessionSync.isLoggingOut) {
      return handler.next(error);
    }
    try {
      final request = error.requestOptions;
      // Another request may already have refreshed the token.
      final stale =
          request.headers['Authorization'] == 'Bearer ${repo.accessToken}';
      if (stale && !await repo.refreshSession()) {
        await AuthSessionSync.clearSession();
        AppNavigator.toLogin();
        return handler.next(error);
      }
      request.headers['Authorization'] = 'Bearer ${repo.accessToken}';
      handler.resolve(await plain.fetch<dynamic>(request));
    } on DioException catch (e) {
      handler.next(e);
    }
  }
}
