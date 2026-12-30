import 'package:sawari/core/api/api_provider.dart';
import 'package:sawari/features/auth/data/auth_repository_impl.dart';
import 'package:sawari/features/booking/domain/booking_repository.dart';
import 'package:sawari/features/onboarding/data/onboarding_repository_impl.dart';
import 'package:sawari/features/owner/domain/owner_repository.dart';
import 'package:sawari/features/owner/data/owner_repository_impl.dart';
import 'package:sawari/features/notification/domain/notification_repository.dart';
import 'package:sawari/features/notification/data/notification_repository_impl.dart';
import 'package:sawari/features/booking/data/booking_repository_impl.dart';
import 'package:sawari/features/profile/data/profile_repository.dart';
import 'package:sawari/features/vehicle/domain/vehicle_repository.dart';
import 'package:sawari/features/vehicle/data/vehicle_data_source.dart';
import 'package:sawari/features/vehicle/data/vehicle_repository_impl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/config/config.dart';
import 'package:sawari/core/storage/secure_storage.dart';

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
      RepositoryProvider<VehicleRepository>(
        create: (_) => VehicleRepositoryImpl(
          useMocks
              ? MockVehicleDataSource()
              : ApiVehicleDataSource(apiProvider.dio),
        ),
      ),
      RepositoryProvider<BookingRepository>(
        create: (_) => useMocks
            ? MockBookingRepository()
            : ApiBookingRepository(apiProvider.dio),
      ),
      RepositoryProvider<ProfileRepository>(
        create: (_) => useMocks
            ? MockProfileRepository()
            : ApiProfileRepository(apiProvider.dio),
      ),
      RepositoryProvider<NotificationRepository>(
        create: (_) => useMocks
            ? MockNotificationRepository()
            : ApiNotificationRepository(apiProvider.dio),
      ),
      RepositoryProvider<OwnerRepository>(
        create: (_) => useMocks
            ? MockOwnerRepository()
            : ApiOwnerRepository(apiProvider.dio),
      ),
    ],
    child: child,
  );
}
