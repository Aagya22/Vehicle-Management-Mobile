import 'package:sawari/features/auth/data/auth_repository_impl.dart';

/// Global access to [AuthRepository] for layers without a BuildContext
/// (e.g. the Dio interceptor). Configured once in bootstrap.
class AuthSessionSync {
  AuthSessionSync._();

  static AuthRepository? _authRepository;

  static void configure({required AuthRepository authRepository}) {
    _authRepository = authRepository;
  }

  static AuthRepository? get repository => _authRepository;

  /// True while logging out: a 401 then is expected, not a timed-out session.
  static bool isLoggingOut = false;

  static bool get isAuthenticated => _authRepository?.isAuthenticated ?? false;

  static Future<void> clearSession() async {
    await _authRepository?.clearAuthSession();
  }
}
