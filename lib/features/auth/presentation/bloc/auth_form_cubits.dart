import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/features/auth/data/auth_repository_impl.dart';
import 'package:sawari/features/auth/domain/entities.dart';

class AuthFormState {
  const AuthFormState({
    this.loading = false,
    this.success = false,
    this.failure,
  });
  final bool loading;
  final bool success;
  final AuthFailureType? failure;
}

class AuthFormCubit extends Cubit<AuthFormState> {
  AuthFormCubit({required this.authRepository}) : super(const AuthFormState());
  final AuthRepository authRepository;

  Future<void> login(String email, String password) =>
      _run(() => authRepository.login(email: email, password: password));

  Future<void> register(
    String name,
    String email,
    String password,
    UserRole role,
  ) => _run(
    () => authRepository.register(
      fullName: name,
      email: email,
      password: password,
      role: role,
    ),
  );

  Future<void> _run(Future<Object?> Function() action) async {
    if (state.loading) return;
    emit(const AuthFormState(loading: true));
    try {
      await action();
      if (!isClosed) emit(const AuthFormState(success: true));
    } on AuthFailure catch (e) {
      if (!isClosed) emit(AuthFormState(failure: e.type));
    }
  }
}
