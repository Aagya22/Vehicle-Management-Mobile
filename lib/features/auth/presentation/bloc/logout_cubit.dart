import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/utils/log.dart';
import 'package:sawari/features/auth/data/auth_repository_impl.dart';
import 'package:sawari/features/auth/services/auth_session_sync.dart';

enum LogoutStatus { idle, loading, done }

class LogoutCubit extends Cubit<LogoutStatus> {
  LogoutCubit({required this.authRepository}) : super(LogoutStatus.idle);
  final AuthRepository authRepository;

  Future<void> logout() async {
    if (state == LogoutStatus.loading) return;
    emit(LogoutStatus.loading);
    AuthSessionSync.isLoggingOut = true;
    try {
      await authRepository.logout();
      emit(LogoutStatus.done);
    } catch (e, s) {
      Log.e(e, s);
      emit(LogoutStatus.idle);
    } finally {
      AuthSessionSync.isLoggingOut = false;
    }
  }
}
