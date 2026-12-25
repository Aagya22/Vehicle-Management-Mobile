import 'package:auto_route/auto_route.dart';
import 'package:sawari/features/onboard/ui/page/splash_screen.dart';

part 'app_router.gr.dart';

/// All routes. After adding/renaming a `@RoutePage()` screen run:
///   dart run build_runner build --delete-conflicting-outputs
/// Never edit app_router.gr.dart by hand.
@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
  ];
}
