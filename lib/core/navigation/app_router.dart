import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:sawari/features/booking/domain/booking_repository.dart';
import 'package:sawari/features/booking/presentation/screens/booking_form_screen.dart';
import 'package:sawari/features/booking/presentation/screens/booking_status_screen.dart';
import 'package:sawari/features/booking/presentation/screens/bookings_screen.dart';
import 'package:sawari/features/booking/presentation/screens/handover_screen.dart';
import 'package:sawari/features/booking/presentation/screens/payment_screen.dart';
import 'package:sawari/features/booking/presentation/screens/review_screen.dart';
import 'package:sawari/features/notification/presentation/screens/notifications_screen.dart';
import 'package:sawari/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:sawari/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:sawari/features/auth/presentation/screens/login_screen.dart';
import 'package:sawari/features/auth/presentation/screens/register_screen.dart';
import 'package:sawari/features/owner/presentation/screens/add_vehicle_screen.dart';
import 'package:sawari/features/owner/presentation/screens/earnings_screen.dart';
import 'package:sawari/features/owner/presentation/screens/my_vehicles_screen.dart';
import 'package:sawari/features/owner/presentation/screens/owner_booking_screen.dart';
import 'package:sawari/features/owner/presentation/screens/owner_dashboard_screen.dart';
import 'package:sawari/features/owner/presentation/screens/owner_requests_screen.dart';
import 'package:sawari/features/owner/presentation/screens/owner_shell_screen.dart';
import 'package:sawari/features/settings/presentation/screens/settings_screen.dart';
import 'package:sawari/features/shell/presentation/screens/main_shell_screen.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';
import 'package:sawari/features/vehicle/presentation/screens/favorites_screen.dart';
import 'package:sawari/features/vehicle/presentation/screens/home_screen.dart';
import 'package:sawari/features/vehicle/presentation/screens/search_screen.dart';
import 'package:sawari/features/vehicle/presentation/screens/vehicle_details_screen.dart';
import 'package:sawari/features/profile/presentation/screens/profile_screen.dart';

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
    AutoRoute(
      page: OwnerShellRoute.page,
      children: [
        AutoRoute(page: OwnerDashboardRoute.page, initial: true),
        AutoRoute(page: MyVehiclesRoute.page),
        AutoRoute(page: OwnerRequestsRoute.page),
        AutoRoute(page: EarningsRoute.page),
        AutoRoute(page: ProfileRoute.page),
      ],
    ),
    AutoRoute(page: AddVehicleRoute.page),
    AutoRoute(page: OwnerBookingRoute.page),
    AutoRoute(
      page: MainShellRoute.page,
      children: [
        AutoRoute(page: HomeRoute.page, initial: true),
        AutoRoute(page: SearchRoute.page),
        AutoRoute(page: BookingsRoute.page),
        AutoRoute(page: FavoritesRoute.page),
        AutoRoute(page: ProfileRoute.page),
      ],
    ),
    AutoRoute(page: VehicleDetailsRoute.page),
    AutoRoute(page: BookingFormRoute.page),
    AutoRoute(page: BookingStatusRoute.page),
    AutoRoute(page: PaymentRoute.page),
    AutoRoute(page: NotificationsRoute.page),
    AutoRoute(page: SettingsRoute.page),
    AutoRoute(page: HandoverRoute.page),
    AutoRoute(page: ReviewRoute.page),
  ];
}
