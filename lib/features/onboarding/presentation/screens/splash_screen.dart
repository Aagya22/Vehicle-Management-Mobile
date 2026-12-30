import 'package:sawari/core/navigation/home_route.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/system_ui/system_ui_config.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/auth/data/auth_repository_impl.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/onboarding/data/onboarding_repository_impl.dart';
import 'package:sawari/features/onboarding/presentation/bloc/splash_cubit.dart';

@RoutePage()
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashCubit(
        authRepository: context.read<AuthRepository>(),
        onboardingRepository: context.read<OnboardingRepository>(),
      )..start(),
      child: BlocListener<SplashCubit, SplashDestination>(
        listener: (context, to) => context.router.replaceAll([
          switch (to) {
            SplashDestination.onboarding => const OnboardingRoute(),
            SplashDestination.home => homeRoute(context.read<AuthRepository>()),
            _ => const LoginRoute(),
          },
        ]),
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiConfig.lightStatusOverlay,
          child: Scaffold(
            backgroundColor: AppColors.pine,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 80),
                    const Text(
                      'सवारी',
                      style: TextStyle(
                        fontSize: 52,
                        fontWeight: FontWeight.w800,
                        color: AppColors.white,
                      ),
                    ),
                    const Text(
                      'SAWARI',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AppColors.marigold,
                      ),
                    ),
                    Text(
                      context.l10n.tagline,
                      style: const TextStyle(color: AppColors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
