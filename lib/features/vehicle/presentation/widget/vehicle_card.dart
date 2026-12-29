import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/vehicle/presentation/bloc/favorites_cubit.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';

class VehicleCard extends StatelessWidget {
  const VehicleCard(this.vehicle, {super.key});
  final Vehicle vehicle;

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      contentPadding: const EdgeInsets.all(12),
      leading: const Icon(
        Icons.directions_car_outlined,
        size: 40,
        color: AppColors.pine,
      ),
      title: Text(vehicle.name),
      subtitle: Text(
        '${vehicle.city} · ★ ${vehicle.rating}\n${npr(vehicle.pricePerDay)} / day',
      ),
      isThreeLine: true,
      trailing: IconButton(
        tooltip: 'Save',
        icon: Icon(
          context.watch<FavoritesCubit>().state.contains(vehicle.id)
              ? Icons.favorite
              : Icons.favorite_border,
        ),
        onPressed: () => context.read<FavoritesCubit>().toggle(vehicle.id),
      ),
      onTap: () => context.router.push(VehicleDetailsRoute(id: vehicle.id)),
    ),
  );
}

/// Loading, error, empty and list states in one place.
class VehicleList extends StatelessWidget {
  const VehicleList({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<LoadCubit<List<Vehicle>>>().state;
    if (state.failed) {
      return Center(
        child: TextButton(
          onPressed: () => context.read<LoadCubit<List<Vehicle>>>().load(),
          child: Text(context.l10n.loadFailed),
        ),
      );
    }
    final list = state.data;
    if (list == null) return const Center(child: CircularProgressIndicator());
    if (list.isEmpty) return Center(child: Text(context.l10n.noMatch));
    return ListView.builder(
      padding: const EdgeInsets.all(AppMetrics.screenPadding),
      itemCount: list.length,
      itemBuilder: (_, i) => VehicleCard(list[i]),
    );
  }
}
