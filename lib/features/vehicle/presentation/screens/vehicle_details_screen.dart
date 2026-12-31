import 'package:sawari/core/utils/terms.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';
import 'package:sawari/features/vehicle/domain/vehicle_repository.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';

@RoutePage()
class VehicleDetailsScreen extends StatelessWidget {
  const VehicleDetailsScreen({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (c) =>
        LoadCubit<Vehicle>(() => c.read<VehicleRepository>().byId(id)),
    child: Scaffold(
      appBar: AppBar(
        actions: const [LanguageButton()],
        title: Text(context.l10n.details),
      ),
      body: BlocBuilder<LoadCubit<Vehicle>, Load<Vehicle>>(
        builder: (context, state) {
          final v = state.data;
          if (state.failed) {
            return Center(
              child: TextButton(
                onPressed: () => context.read<LoadCubit<Vehicle>>().load(),
                child: Text(context.l10n.loadFailed),
              ),
            );
          }
          if (v == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView(
            padding: const EdgeInsets.all(AppMetrics.screenPadding),
            children: [
              Container(
                height: 180,
                color: AppColors.imagePlaceholder,
                child: const Icon(Icons.directions_car_outlined, size: 72),
              ),
              const SizedBox(height: 16),
              Text(v.name, style: Theme.of(context).textTheme.headlineSmall),
              Text('${term(context, v.type)} · ${v.city} · ★ ${v.rating}'),
              for (final (label, value) in [
                (context.l10n.transmission, term(context, v.transmission)),
                (context.l10n.fuel, term(context, v.fuel)),
                (context.l10n.seats, '${v.seats}'),
                (context.l10n.owner, v.ownerName),
                (context.l10n.perDay, npr(v.pricePerDay)),
                (context.l10n.deposit, npr(v.deposit)),
              ])
                ListTile(title: Text(label), trailing: Text(value)),
              FilledButton(
                onPressed: v.available
                    ? () => context.router.push(BookingFormRoute(vehicle: v))
                    : null,
                child: Text(context.l10n.bookNow),
              ),
            ],
          );
        },
      ),
    ),
  );
}
