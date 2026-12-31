import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';
import 'package:sawari/features/vehicle/domain/vehicle_repository.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';
import 'package:sawari/features/vehicle/presentation/widget/vehicle_card.dart';
import 'package:sawari/features/vehicle/presentation/bloc/favorites_cubit.dart';

@RoutePage()
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (c) => LoadCubit<List<Vehicle>>(
      () => c.read<VehicleRepository>().search(const VehicleFilter()),
    ),
    child: Scaffold(
      appBar: AppBar(
        actions: const [LanguageButton()],
        title: Text(context.l10n.saved),
      ),
      body: Builder(
        builder: (context) {
          final ids = context.watch<FavoritesCubit>().state;
          final all = context.watch<LoadCubit<List<Vehicle>>>().state;
          if (ids.isEmpty) {
            return Center(child: Text(context.l10n.saveHint));
          }
          if (all.failed) {
            return Center(
              child: TextButton(
                onPressed: () =>
                    context.read<LoadCubit<List<Vehicle>>>().load(),
                child: Text(context.l10n.loadFailed),
              ),
            );
          }
          if (all.data == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView(
            padding: const EdgeInsets.all(AppMetrics.screenPadding),
            children: [
              for (final v in all.data!)
                if (ids.contains(v.id)) VehicleCard(v),
            ],
          );
        },
      ),
    ),
  );
}
