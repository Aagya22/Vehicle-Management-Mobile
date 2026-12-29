import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/utils/log.dart';
import 'package:sawari/features/auth/data/auth_repository_impl.dart';
import 'package:sawari/features/onboarding/data/onboarding_repository_impl.dart';

enum SplashDestination { loading, onboarding, login, home }

class SplashCubit extends Cubit<SplashDestination> {
  SplashCubit({
    required this.authRepository,
    required this.onboardingRepository,
  }) : super(SplashDestination.loading);
  final AuthRepository authRepository;
  final OnboardingRepository onboardingRepository;

  Future<void> start() async {
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    var next = SplashDestination.login;
    // var next = SplashDestination.home;

    try {
      if (authRepository.isAuthenticated) {
        next = SplashDestination.home;
      } else if (!await onboardingRepository.isSeen()) {
        next = SplashDestination.onboarding;
      }
    } catch (e, s) {
      Log.e(e, s);
    }
    if (!isClosed) emit(next);
  }
}
