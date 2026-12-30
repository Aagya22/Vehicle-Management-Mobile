import 'package:dio/dio.dart';
import 'package:sawari/core/api/api_provider.dart';
import 'package:sawari/core/storage/secure_storage.dart';
import 'package:sawari/core/utils/log.dart';
import 'package:sawari/features/auth/domain/entities.dart';

/// The API paths and response keys are assumptions: match them to your backend.
class AuthRepository {
  AuthRepository({required this.apiProvider, required this.secureStorage});

  final ApiProvider apiProvider;
  final SecureStorage secureStorage;

  static const _access = 'access_token',
      _refresh = 'refresh_token',
      _role = 'role';
  String? _accessToken, _refreshToken;
  UserRole _userRole = UserRole.customer;

  bool get isOwner => _userRole == UserRole.owner;

  String? get accessToken => _accessToken;
  bool get isAuthenticated => _refreshToken != null;

  /// Call once in bootstrap, before runApp.
  Future<void> restoreSession() async {
    try {
      _accessToken = await secureStorage.read(_access);
      _refreshToken = await secureStorage.read(_refresh);
      _userRole = _parseRole(await secureStorage.read(_role));
    } catch (e, s) {
      Log.e(e, s);
    }
  }

  static UserRole _parseRole(Object? name) =>
      UserRole.values.asNameMap()[name] ?? UserRole.customer;

  Future<User?> login({required String email, required String password}) =>
      _authenticate('/auth/login', {
        'email': email.trim().toLowerCase(),
        'password': password,
      });

  Future<User?> register({
    required String fullName,
    required String email,
    required String password,
    required UserRole role,
  }) {
    return _authenticate('/auth/register', {
      'role': role.name,
      'fullName': fullName.trim(),
      'email': email.trim().toLowerCase(),
      'password': password,
    });
  }

  Future<User?> _authenticate(String path, Map<String, dynamic> body) async {
    try {
      final res = await apiProvider.plain.post<Map<String, dynamic>>(
        path,
        data: body,
      );
      await _save(res.data!);
      final user = res.data!['user'] as Map<String, dynamic>?;
      _userRole = _parseRole(user?['role'] ?? body['role']);
      await secureStorage.write(_role, _userRole.name);
      return user == null ? null : User.fromJson(user);
    } on DioException catch (e) {
      throw AuthFailure(switch (e.response?.statusCode) {
        401 => AuthFailureType.invalidCredentials,
        409 => AuthFailureType.emailTaken,
        null => AuthFailureType.network,
        _ => AuthFailureType.unknown,
      });
    } catch (e, s) {
      Log.e(e, s);
      throw const AuthFailure(AuthFailureType.unknown);
    }
  }

  /// False means the session is no longer valid. Network errors are rethrown.
  Future<bool> refreshSession() async {
    if (_refreshToken == null) return false;
    try {
      final res = await apiProvider.plain.post<Map<String, dynamic>>(
        '/auth/refresh',
        data: {'refreshToken': _refreshToken},
      );
      await _save(res.data!);
      return true;
    } on DioException catch (e) {
      final code = e.response?.statusCode;
      if (code == 401 || code == 403) return false;
      rethrow;
    }
  }

  Future<void> _save(Map<String, dynamic> json) async {
    final access = json['accessToken'] as String;
    final refresh = json['refreshToken'] as String? ?? _refreshToken!;
    await secureStorage.write(_access, access);
    await secureStorage.write(_refresh, refresh);
    _accessToken = access;
    _refreshToken = refresh;
  }

  /// Revokes the token on the server if possible, then always clears locally.
  Future<void> logout() async {
    try {
      await apiProvider.plain.post<void>(
        '/auth/logout',
        data: {'refreshToken': _refreshToken},
        options: Options(headers: {'Authorization': 'Bearer $_accessToken'}),
      );
    } on DioException catch (e) {
      Log.e(e);
    }
    await clearAuthSession();
  }

  Future<void> clearAuthSession() async {
    _accessToken = _refreshToken = null;
    _userRole = UserRole.customer;
    for (final key in [_access, _refresh, _role]) {
      await secureStorage.delete(key);
    }
  }
}
