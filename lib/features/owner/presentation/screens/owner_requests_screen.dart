import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';
import 'package:sawari/features/owner/domain/owner_repository.dart';
import 'package:sawari/features/owner/presentation/widget/request_status.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';

@RoutePage()
class OwnerRequestsScreen extends StatelessWidget {
  const OwnerRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (c) => LoadCubit<List<OwnerRequest>>(
      () => c.read<OwnerRepository>().requests(),
    ),
    child: Scaffold(
      appBar: AppBar(
        actions: const [LanguageButton()],
        title: Text(context.l10n.requests),
      ),
      body: BlocBuilder<LoadCubit<List<OwnerRequest>>, Load<List<OwnerRequest>>>(
        builder: (context, s) {
          final t = context.l10n;
          final cubit = context.read<LoadCubit<List<OwnerRequest>>>();
          if (s.failed) {
            return Center(
              child: TextButton(onPressed: cubit.load, child: Text(t.retry)),
            );
          }
          final list = s.data;
          if (list == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (list.isEmpty) return Center(child: Text(t.noBookings));
          return ListView(
            padding: const EdgeInsets.all(AppMetrics.screenPadding),
            children: [
              for (final r in list)
                Card(
                  child: ListTile(
                    title: Text('${r.customer} · ${r.vehicleName}'),
                    subtitle: Text(
                      '${npr(r.amount)} · ${requestStatus(context, r.status)}',
                    ),
                    onTap: () async {
                      await context.router.push(OwnerBookingRoute(id: r.id));
                      if (!cubit.isClosed) await cubit.load();
                    },
                  ),
                ),
            ],
          );
        },
      ),
    ),
  );
}
