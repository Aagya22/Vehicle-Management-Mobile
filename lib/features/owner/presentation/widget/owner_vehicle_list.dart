import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/core/utils/toast_message_util.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';
import 'package:sawari/features/owner/domain/owner_repository.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';
import 'package:sawari/core/utils/log.dart';

/// Used by the dashboard (with summary) and My Vehicles.
class OwnerVehicleList extends StatelessWidget {
  const OwnerVehicleList({super.key, this.summary = false});
  final bool summary;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (c) => LoadCubit<List<OwnerVehicle>>(
      () => c.read<OwnerRepository>().vehicles(),
    ),
    child: BlocBuilder<LoadCubit<List<OwnerVehicle>>, Load<List<OwnerVehicle>>>(
      builder: (context, s) {
        final t = context.l10n;
        final cubit = context.read<LoadCubit<List<OwnerVehicle>>>();
        if (s.failed) {
          return Center(
            child: TextButton(onPressed: cubit.load, child: Text(t.retry)),
          );
        }
        final list = s.data;
        if (list == null)
          return const Center(child: CircularProgressIndicator());
        int count(String status) =>
            list.where((v) => v.status == status).length;
        return ListView(
          padding: const EdgeInsets.all(AppMetrics.screenPadding),
          children: [
            if (summary) ...[
              ListTile(title: Text(t.listed), trailing: Text('${list.length}')),
              ListTile(
                title: Text(t.active),
                trailing: Text('${count('active')}'),
              ),
              ListTile(
                title: Text(t.pending),
                trailing: Text('${count('pending')}'),
              ),
            ],
            if (list.isEmpty) Text(t.noVehicles),
            for (final v in list)
              Card(
                child: SwitchListTile(
                  title: Text(v.name),
                  subtitle: Text(
                    '${npr(v.price)} · ${switch (v.status) {
                      'active' => t.active,
                      'pending' => t.pending,
                      'rejected' => t.rejected,
                      _ => t.unavailable,
                    }}',
                  ),
                  value: v.status == 'active',
                  onChanged: v.status == 'active' || v.status == 'unavailable'
                      ? (on) async {
                          try {
                            await context.read<OwnerRepository>().setAvailable(
                              v.id,
                              on,
                            );
                            if (!cubit.isClosed) await cubit.load();
                          } catch (e, stack) {
                            Log.e(e, stack);
                            ToastMessageUtils.error(t.errorUnknown);
                          }
                        }
                      : null,
                ),
              ),
            FilledButton(
              onPressed: () async {
                await context.router.push(const AddVehicleRoute());
                if (!cubit.isClosed) await cubit.load();
              },
              child: Text(t.addVehicle),
            ),
          ],
        );
      },
    ),
  );
}
