import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';
import 'package:sawari/features/owner/domain/owner_repository.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';

/// Derived from the owner's bookings until the API has an earnings endpoint.
@RoutePage()
class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (c) => LoadCubit<List<OwnerRequest>>(
      () => c.read<OwnerRepository>().requests(),
    ),
    child: Scaffold(
      appBar: AppBar(
        actions: const [LanguageButton()],
        title: Text(context.l10n.earnings),
      ),
      body:
          BlocBuilder<LoadCubit<List<OwnerRequest>>, Load<List<OwnerRequest>>>(
            builder: (context, s) {
              final t = context.l10n;
              final cubit = context.read<LoadCubit<List<OwnerRequest>>>();
              if (s.failed) {
                return Center(
                  child: TextButton(
                    onPressed: cubit.load,
                    child: Text(t.retry),
                  ),
                );
              }
              final list = s.data;
              if (list == null) {
                return const Center(child: CircularProgressIndicator());
              }
              final done = list.where((r) => r.status == 'returned').toList();
              int sum(Iterable<OwnerRequest> rows) =>
                  rows.fold(0, (a, r) => a + r.amount);
              return RefreshIndicator(
                onRefresh: cubit.load,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(AppMetrics.screenPadding),
                  children: [
                    ListTile(
                      title: Text(t.totalEarnings),
                      trailing: Text(npr(sum(done))),
                    ),
                    ListTile(
                      title: Text(t.pendingPayments),
                      trailing: Text(
                        npr(sum(list.where((r) => r.status == 'approved'))),
                      ),
                    ),
                    ListTile(
                      title: Text(t.completedRentals),
                      trailing: Text('${done.length}'),
                    ),
                    ListTile(title: Text(t.payout), trailing: Text(t.notAdded)),
                    const Divider(),
                    for (final r in done)
                      ListTile(
                        title: Text(r.vehicleName),
                        subtitle: Text(
                          MaterialLocalizations.of(context)
                              .formatMediumDate(r.to),
                        ),
                        trailing: Text(npr(r.amount)),
                      ),
                  ],
                ),
              );
            },
          ),
    ),
  );
}
