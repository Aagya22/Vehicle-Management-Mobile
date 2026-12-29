import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/api/api_provider.dart';
import 'package:sawari/core/config/config.dart';
import 'package:sawari/core/storage/secure_storage.dart';
import 'package:sawari/features/auth/data/auth_repository_impl.dart';
import 'package:sawari/features/onboarding/data/onboarding_repository_impl.dart';

/// App-wide DI. Register every feature repository here (lazy).
class MultiRepositoryWrapper extends StatelessWidget {
  const MultiRepositoryWrapper({
    super.key,
    required this.child,
    required this.env,
    required this.apiProvider,
    required this.authRepository,
  });

  final Widget child;
  final Env env;
  final ApiProvider apiProvider;
  final AuthRepository authRepository;

  @override
  Widget build(BuildContext context) => MultiRepositoryProvider(
    providers: [
      RepositoryProvider<Env>.value(value: env),
      RepositoryProvider<SecureStorage>.value(
        value: authRepository.secureStorage,
      ),
      RepositoryProvider<ApiProvider>.value(value: apiProvider),
      RepositoryProvider<AuthRepository>.value(value: authRepository),
      RepositoryProvider<OnboardingRepository>(
        create: (_) => OnboardingRepository(),
      ),
    ],
    child: child,
  );
}
