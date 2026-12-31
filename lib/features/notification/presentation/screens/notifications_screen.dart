import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';
import 'package:sawari/features/notification/domain/notification_repository.dart';

@RoutePage()
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return BlocProvider(
      create: (c) => LoadCubit<List<AppNotification>>(
        () => c.read<NotificationRepository>().all(),
      ),
      child: Scaffold(
        appBar: AppBar(
          actions: const [LanguageButton()],
          title: Text(t.notifications),
        ),
        body:
            BlocBuilder<
              LoadCubit<List<AppNotification>>,
              Load<List<AppNotification>>
            >(
              builder: (context, s) {
                if (s.failed) {
                  return Center(
                    child: TextButton(
                      onPressed: () => context
                          .read<LoadCubit<List<AppNotification>>>()
                          .load(),
                      child: Text(t.retry),
                    ),
                  );
                }
                final list = s.data;
                if (list == null)
                  return const Center(child: CircularProgressIndicator());
                if (list.isEmpty) return Center(child: Text(t.noNotifications));
                return ListView(
                  children: [
                    for (final n in list)
                      ListTile(
                        leading: const Icon(Icons.notifications_outlined),
                        title: Text(switch (n.type) {
                          'approved' => t.noteApproved,
                          'payment' => t.paymentDone,
                          'returnDue' => t.noteReturn,
                          _ => t.notifications,
                        }),
                        onTap: n.bookingId == null
                            ? null
                            : () => context.router.push(
                                BookingStatusRoute(id: n.bookingId!),
                              ),
                      ),
                  ],
                );
              },
            ),
      ),
    );
  }
}
