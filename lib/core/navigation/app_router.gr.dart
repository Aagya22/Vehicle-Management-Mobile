// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AddVehicleScreen]
class AddVehicleRoute extends PageRouteInfo<void> {
  const AddVehicleRoute({List<PageRouteInfo>? children})
    : super(AddVehicleRoute.name, initialChildren: children);

  static const String name = 'AddVehicleRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddVehicleScreen();
    },
  );
}

/// generated route for
/// [BookingFormScreen]
class BookingFormRoute extends PageRouteInfo<BookingFormRouteArgs> {
  BookingFormRoute({
    Key? key,
    required Vehicle vehicle,
    List<PageRouteInfo>? children,
  }) : super(
         BookingFormRoute.name,
         args: BookingFormRouteArgs(key: key, vehicle: vehicle),
         initialChildren: children,
       );

  static const String name = 'BookingFormRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BookingFormRouteArgs>();
      return BookingFormScreen(key: args.key, vehicle: args.vehicle);
    },
  );
}

class BookingFormRouteArgs {
  const BookingFormRouteArgs({this.key, required this.vehicle});

  final Key? key;

  final Vehicle vehicle;

  @override
  String toString() {
    return 'BookingFormRouteArgs{key: $key, vehicle: $vehicle}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BookingFormRouteArgs) return false;
    return key == other.key && vehicle == other.vehicle;
  }

  @override
  int get hashCode => key.hashCode ^ vehicle.hashCode;
}

/// generated route for
/// [BookingStatusScreen]
class BookingStatusRoute extends PageRouteInfo<BookingStatusRouteArgs> {
  BookingStatusRoute({
    Key? key,
    required String id,
    List<PageRouteInfo>? children,
  }) : super(
         BookingStatusRoute.name,
         args: BookingStatusRouteArgs(key: key, id: id),
         initialChildren: children,
       );

  static const String name = 'BookingStatusRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BookingStatusRouteArgs>();
      return BookingStatusScreen(key: args.key, id: args.id);
    },
  );
}

class BookingStatusRouteArgs {
  const BookingStatusRouteArgs({this.key, required this.id});

  final Key? key;

  final String id;

  @override
  String toString() {
    return 'BookingStatusRouteArgs{key: $key, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BookingStatusRouteArgs) return false;
    return key == other.key && id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode;
}

/// generated route for
/// [BookingsScreen]
class BookingsRoute extends PageRouteInfo<void> {
  const BookingsRoute({List<PageRouteInfo>? children})
    : super(BookingsRoute.name, initialChildren: children);

  static const String name = 'BookingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BookingsScreen();
    },
  );
}

/// generated route for
/// [EarningsScreen]
class EarningsRoute extends PageRouteInfo<void> {
  const EarningsRoute({List<PageRouteInfo>? children})
    : super(EarningsRoute.name, initialChildren: children);

  static const String name = 'EarningsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const EarningsScreen();
    },
  );
}

/// generated route for
/// [FavoritesScreen]
class FavoritesRoute extends PageRouteInfo<void> {
  const FavoritesRoute({List<PageRouteInfo>? children})
    : super(FavoritesRoute.name, initialChildren: children);

  static const String name = 'FavoritesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const FavoritesScreen();
    },
  );
}

/// generated route for
/// [HandoverScreen]
class HandoverRoute extends PageRouteInfo<HandoverRouteArgs> {
  HandoverRoute({
    Key? key,
    required String bookingId,
    required bool isReturn,
    List<PageRouteInfo>? children,
  }) : super(
         HandoverRoute.name,
         args: HandoverRouteArgs(
           key: key,
           bookingId: bookingId,
           isReturn: isReturn,
         ),
         initialChildren: children,
       );

  static const String name = 'HandoverRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HandoverRouteArgs>();
      return HandoverScreen(
        key: args.key,
        bookingId: args.bookingId,
        isReturn: args.isReturn,
      );
    },
  );
}

class HandoverRouteArgs {
  const HandoverRouteArgs({
    this.key,
    required this.bookingId,
    required this.isReturn,
  });

  final Key? key;

  final String bookingId;

  final bool isReturn;

  @override
  String toString() {
    return 'HandoverRouteArgs{key: $key, bookingId: $bookingId, isReturn: $isReturn}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HandoverRouteArgs) return false;
    return key == other.key &&
        bookingId == other.bookingId &&
        isReturn == other.isReturn;
  }

  @override
  int get hashCode => key.hashCode ^ bookingId.hashCode ^ isReturn.hashCode;
}

/// generated route for
/// [HomeScreen]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeScreen();
    },
  );
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginScreen();
    },
  );
}

/// generated route for
/// [MainShellScreen]
class MainShellRoute extends PageRouteInfo<void> {
  const MainShellRoute({List<PageRouteInfo>? children})
    : super(MainShellRoute.name, initialChildren: children);

  static const String name = 'MainShellRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MainShellScreen();
    },
  );
}

/// generated route for
/// [MyVehiclesScreen]
class MyVehiclesRoute extends PageRouteInfo<void> {
  const MyVehiclesRoute({List<PageRouteInfo>? children})
    : super(MyVehiclesRoute.name, initialChildren: children);

  static const String name = 'MyVehiclesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MyVehiclesScreen();
    },
  );
}

/// generated route for
/// [NotificationsScreen]
class NotificationsRoute extends PageRouteInfo<void> {
  const NotificationsRoute({List<PageRouteInfo>? children})
    : super(NotificationsRoute.name, initialChildren: children);

  static const String name = 'NotificationsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const NotificationsScreen();
    },
  );
}

/// generated route for
/// [OnboardingScreen]
class OnboardingRoute extends PageRouteInfo<void> {
  const OnboardingRoute({List<PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OnboardingScreen();
    },
  );
}

/// generated route for
/// [OwnerBookingScreen]
class OwnerBookingRoute extends PageRouteInfo<OwnerBookingRouteArgs> {
  OwnerBookingRoute({
    Key? key,
    required String id,
    List<PageRouteInfo>? children,
  }) : super(
         OwnerBookingRoute.name,
         args: OwnerBookingRouteArgs(key: key, id: id),
         initialChildren: children,
       );

  static const String name = 'OwnerBookingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OwnerBookingRouteArgs>();
      return OwnerBookingScreen(key: args.key, id: args.id);
    },
  );
}

class OwnerBookingRouteArgs {
  const OwnerBookingRouteArgs({this.key, required this.id});

  final Key? key;

  final String id;

  @override
  String toString() {
    return 'OwnerBookingRouteArgs{key: $key, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OwnerBookingRouteArgs) return false;
    return key == other.key && id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode;
}

/// generated route for
/// [OwnerDashboardScreen]
class OwnerDashboardRoute extends PageRouteInfo<void> {
  const OwnerDashboardRoute({List<PageRouteInfo>? children})
    : super(OwnerDashboardRoute.name, initialChildren: children);

  static const String name = 'OwnerDashboardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OwnerDashboardScreen();
    },
  );
}

/// generated route for
/// [OwnerRequestsScreen]
class OwnerRequestsRoute extends PageRouteInfo<void> {
  const OwnerRequestsRoute({List<PageRouteInfo>? children})
    : super(OwnerRequestsRoute.name, initialChildren: children);

  static const String name = 'OwnerRequestsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OwnerRequestsScreen();
    },
  );
}

/// generated route for
/// [OwnerShellScreen]
class OwnerShellRoute extends PageRouteInfo<void> {
  const OwnerShellRoute({List<PageRouteInfo>? children})
    : super(OwnerShellRoute.name, initialChildren: children);

  static const String name = 'OwnerShellRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OwnerShellScreen();
    },
  );
}

/// generated route for
/// [PaymentScreen]
class PaymentRoute extends PageRouteInfo<PaymentRouteArgs> {
  PaymentRoute({
    Key? key,
    required Booking booking,
    List<PageRouteInfo>? children,
  }) : super(
         PaymentRoute.name,
         args: PaymentRouteArgs(key: key, booking: booking),
         initialChildren: children,
       );

  static const String name = 'PaymentRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentRouteArgs>();
      return PaymentScreen(key: args.key, booking: args.booking);
    },
  );
}

class PaymentRouteArgs {
  const PaymentRouteArgs({this.key, required this.booking});

  final Key? key;

  final Booking booking;

  @override
  String toString() {
    return 'PaymentRouteArgs{key: $key, booking: $booking}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PaymentRouteArgs) return false;
    return key == other.key && booking == other.booking;
  }

  @override
  int get hashCode => key.hashCode ^ booking.hashCode;
}

/// generated route for
/// [ProfileScreen]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileScreen();
    },
  );
}

/// generated route for
/// [RegisterScreen]
class RegisterRoute extends PageRouteInfo<void> {
  const RegisterRoute({List<PageRouteInfo>? children})
    : super(RegisterRoute.name, initialChildren: children);

  static const String name = 'RegisterRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RegisterScreen();
    },
  );
}

/// generated route for
/// [ReviewScreen]
class ReviewRoute extends PageRouteInfo<ReviewRouteArgs> {
  ReviewRoute({
    Key? key,
    required String bookingId,
    List<PageRouteInfo>? children,
  }) : super(
         ReviewRoute.name,
         args: ReviewRouteArgs(key: key, bookingId: bookingId),
         initialChildren: children,
       );

  static const String name = 'ReviewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ReviewRouteArgs>();
      return ReviewScreen(key: args.key, bookingId: args.bookingId);
    },
  );
}

class ReviewRouteArgs {
  const ReviewRouteArgs({this.key, required this.bookingId});

  final Key? key;

  final String bookingId;

  @override
  String toString() {
    return 'ReviewRouteArgs{key: $key, bookingId: $bookingId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ReviewRouteArgs) return false;
    return key == other.key && bookingId == other.bookingId;
  }

  @override
  int get hashCode => key.hashCode ^ bookingId.hashCode;
}

/// generated route for
/// [SearchScreen]
class SearchRoute extends PageRouteInfo<SearchRouteArgs> {
  SearchRoute({Key? key, String? type, List<PageRouteInfo>? children})
    : super(
        SearchRoute.name,
        args: SearchRouteArgs(key: key, type: type),
        initialChildren: children,
      );

  static const String name = 'SearchRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SearchRouteArgs>(
        orElse: () => const SearchRouteArgs(),
      );
      return SearchScreen(key: args.key, type: args.type);
    },
  );
}

class SearchRouteArgs {
  const SearchRouteArgs({this.key, this.type});

  final Key? key;

  final String? type;

  @override
  String toString() {
    return 'SearchRouteArgs{key: $key, type: $type}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SearchRouteArgs) return false;
    return key == other.key && type == other.type;
  }

  @override
  int get hashCode => key.hashCode ^ type.hashCode;
}

/// generated route for
/// [SettingsScreen]
class SettingsRoute extends PageRouteInfo<void> {
  const SettingsRoute({List<PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingsScreen();
    },
  );
}

/// generated route for
/// [SplashScreen]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashScreen();
    },
  );
}

/// generated route for
/// [VehicleDetailsScreen]
class VehicleDetailsRoute extends PageRouteInfo<VehicleDetailsRouteArgs> {
  VehicleDetailsRoute({
    Key? key,
    required String id,
    List<PageRouteInfo>? children,
  }) : super(
         VehicleDetailsRoute.name,
         args: VehicleDetailsRouteArgs(key: key, id: id),
         initialChildren: children,
       );

  static const String name = 'VehicleDetailsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VehicleDetailsRouteArgs>();
      return VehicleDetailsScreen(key: args.key, id: args.id);
    },
  );
}

class VehicleDetailsRouteArgs {
  const VehicleDetailsRouteArgs({this.key, required this.id});

  final Key? key;

  final String id;

  @override
  String toString() {
    return 'VehicleDetailsRouteArgs{key: $key, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! VehicleDetailsRouteArgs) return false;
    return key == other.key && id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode;
}
