import 'package:dio/dio.dart';

/// Try 'wrongpass' for a 401 and taken@example.com for a 409.
class MockAuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final body = options.data is Map ? options.data as Map : const {};
    final error = body['password'] == 'wrongpass'
        ? 401
        : options.path == '/auth/register' &&
              body['email'] == 'taken@example.com'
        ? 409
        : null;
    if (error != null) {
      return handler.reject(
        DioException(
          requestOptions: options,
          response: Response<void>(requestOptions: options, statusCode: error),
        ),
      );
    }
    handler.resolve(
      Response<Map<String, dynamic>>(
        requestOptions: options,
        statusCode: 200,
        data: <String, dynamic>{
          'accessToken': 'mock-access',
          'refreshToken': 'mock-refresh',
          'user': <String, dynamic>{
            'id': '1',
            'fullName': body['fullName'] ?? 'Mock User',
            'email': body['email'] ?? '',
            // Mock login: an email containing "owner" signs in as an owner.
            'role':
                body['role'] ??
                ('${body['email']}'.contains('owner') ? 'owner' : 'customer'),
          },
        },
      ),
    );
  }
}
