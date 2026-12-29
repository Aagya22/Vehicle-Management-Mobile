import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';
import 'package:sawari/features/booking/domain/booking.dart';
import 'package:sawari/features/booking/presentation/widget/booking_card.dart';

@RoutePage()
class BookingStatusScreen extends StatelessWidget {
  const BookingStatusScreen({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return BlocProvider(
      create: (c) =>
          LoadCubit<Booking>(() => c.read<BookingRepository>().byId(id)),
      child: Scaffold(
        appBar: AppBar(title: Text(t.bookingStatus)),
        body: BlocBuilder<LoadCubit<Booking>, Load<Booking>>(
          builder: (context, s) {
            final b = s.data;
            if (s.failed) {
              return Center(
                child: TextButton(
                  onPressed: () => context.read<LoadCubit<Booking>>().load(),
                  child: Text(t.retry),
                ),
              );
            }
            if (b == null)
              return const Center(child: CircularProgressIndicator());
            return ListView(
              padding: const EdgeInsets.all(AppMetrics.screenPadding),
              children: [
                BookingCard(b, tappable: false),
                ListTile(title: Text(t.reference), trailing: Text(b.id)),
                ListTile(title: Text(t.total), trailing: Text(npr(b.total))),
                if (b.status == BookingStatus.pending) ...[
                  Text(t.pendingText),
                  OutlinedButton(
                    onPressed: () => context.read<LoadCubit<Booking>>().load(),
                    child: Text(t.checkStatus),
                  ),
                ],
                if (b.status == BookingStatus.approved)
                  FilledButton(
                    onPressed: () =>
                        context.router.replace(PaymentRoute(booking: b)),
                    child: Text(t.payNow),
                  ),
                TextButton(
                  onPressed: () => context.router.root.replaceAll([
                    MainShellRoute(children: [BookingsRoute()]),
                  ]),
                  child: Text(t.navBookings),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
