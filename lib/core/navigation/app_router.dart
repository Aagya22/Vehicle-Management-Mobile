import 'package:auto_route/auto_route.dart';
import 'package:sawari/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:sawari/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:sawari/features/auth/presentation/screens/login_screen.dart';
import 'package:sawari/features/auth/presentation/screens/register_screen.dart';
import 'package:sawari/features/auth/presentation/screens/home_placeholder_screen.dart';

part 'app_router.gr.dart';

/// All routes. After adding/renaming a `@RoutePage()` screen run:
///   dart run build_runner build --delete-conflicting-outputs
/// Never edit app_router.gr.dart by hand.
@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: OnboardingRoute.page),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: RegisterRoute.page),
    AutoRoute(page: HomePlaceholderRoute.page),
  ];
}
