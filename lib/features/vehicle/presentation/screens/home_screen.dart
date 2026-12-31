import 'package:sawari/core/utils/terms.dart';
import 'package:sawari/features/auth/domain/entities.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';
import 'package:sawari/features/vehicle/domain/vehicle_repository.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';
import 'package:sawari/features/vehicle/presentation/widget/vehicle_card.dart';
import 'package:sawari/features/profile/data/profile_repository.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (c) => LoadCubit<List<Vehicle>>(
          () => c.read<VehicleRepository>().search(const VehicleFilter()),
        ),
      ),
      BlocProvider(
        create: (c) => LoadCubit<User>(() => c.read<ProfileRepository>().me()),
      ),
    ],
    child: Scaffold(
      appBar: AppBar(actions: const [LanguageButton()]),
      body: SafeArea(
        child: Builder(
          builder: (context) {
            final user = context.watch<LoadCubit<User>>().state.data;
            final vehicles = context.watch<LoadCubit<List<Vehicle>>>().state;
            final text = Theme.of(context).textTheme;
            return ListView(
              padding: const EdgeInsets.all(AppMetrics.screenPadding),
              children: [
                Text(
                  '${context.l10n.namaste}, ${user?.fullName.split(' ').first ?? ''}',
                  style: text.headlineSmall,
                ),
                Text(context.l10n.whereTo),
                const SizedBox(height: 12),
                FilledButton.icon(
                  icon: const Icon(Icons.search),
                  label: Text(context.l10n.findVehicles),
                  onPressed: () => context.navigateTo(SearchRoute()),
                ),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final type in ['Car', 'SUV', 'Jeep', 'Bike'])
                      ActionChip(
                        label: Text(term(context, type)),
                        onPressed: () =>
                            context.navigateTo(SearchRoute(type: type)),
                      ),
                  ],
                ),
                Text(context.l10n.recommended, style: text.titleMedium),
                if (vehicles.failed)
                  TextButton(
                    onPressed: () =>
                        context.read<LoadCubit<List<Vehicle>>>().load(),
                    child: Text(context.l10n.loadFailed),
                  )
                else if (vehicles.data == null)
                  const Center(child: CircularProgressIndicator())
                else
                  for (final v in vehicles.data!) VehicleCard(v),
              ],
            );
          },
        ),
      ),
    ),
  );
}
