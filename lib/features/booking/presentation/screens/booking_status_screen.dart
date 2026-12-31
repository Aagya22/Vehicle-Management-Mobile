import 'package:sawari/core/utils/toast_message_util.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/booking/domain/booking_repository.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';
import 'package:sawari/features/booking/presentation/bloc/action_cubit.dart';
import 'package:sawari/features/booking/presentation/widget/booking_card.dart';

/// Booking details for every status.
@RoutePage()
class BookingStatusScreen extends StatelessWidget {
  const BookingStatusScreen({super.key, required this.id});
  final String id;

  Future<void> _cancel(BuildContext context) async {
    final t = context.l10n;
    final action = context.read<ActionCubit>();
    final repo = context.read<BookingRepository>();
    final yes = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(t.cancelAsk),
        content: Text(t.refundNote),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: Text(t.goBack),
          ),
          TextButton(
            onPressed: () => Navigator.pop(d, true),
            child: Text(t.cancelBooking),
          ),
        ],
      ),
    );
    if (yes ?? false) {
      await action.run(() async {
        await repo.cancel(id);
        return t.bookingCancelled;
      });
    }
  }

  Future<void> _open(BuildContext context, PageRouteInfo route) async {
    final booking = context.read<LoadCubit<Booking>>();
    await context.router.push(route);
    if (!booking.isClosed) await booking.load();
  }

  Future<void> _extend(BuildContext context, Booking b) async {
    final t = context.l10n;
    final action = context.read<ActionCubit>();
    final repo = context.read<BookingRepository>();
    final until = await showDatePicker(
      context: context,
      firstDate: DateUtils.addDaysToDate(b.to, 1),
      lastDate: DateUtils.addDaysToDate(b.to, 30),
    );
    if (until == null) return;
    await action.run(() async {
      await repo.requestExtension(id, until);
      return t.extensionSent;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (c) =>
              LoadCubit<Booking>(() => c.read<BookingRepository>().byId(id)),
        ),
        BlocProvider(create: (_) => ActionCubit()),
      ],
      child: BlocListener<ActionCubit, ActionState>(
        listener: (context, a) {
          if (a.failed) ToastMessageUtils.error(t.errorUnknown);
          if (a.result case final String message) {
            ToastMessageUtils.success(message);
            context.read<LoadCubit<Booking>>().load();
          }
        },
        child: Scaffold(
          appBar: AppBar(
            actions: const [LanguageButton()],
            title: Text(t.bookingStatus),
          ),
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
              final canCancel = const [
                BookingStatus.pending,
                BookingStatus.approved,
                BookingStatus.upcoming,
              ].contains(b.status);
              return ListView(
                padding: const EdgeInsets.all(AppMetrics.screenPadding),
                children: [
                  BookingCard(b, tappable: false),
                  ListTile(title: Text(t.reference), trailing: Text(b.id)),
                  ListTile(title: Text(t.total), trailing: Text(npr(b.total))),
                  ListTile(
                    title: Text(t.owner),
                    subtitle: const Text('98XXXXXXXX'),
                  ),
                  ExpansionTile(
                    title: Text(t.agreement),
                    children: [Text(t.agreementText)],
                  ),
                  ExpansionTile(
                    title: Text(t.returnGuide),
                    children: [Text(t.returnText)],
                  ),
                  if (b.status == BookingStatus.pending) ...[
                    Text(t.pendingText),
                    OutlinedButton(
                      onPressed: () =>
                          context.read<LoadCubit<Booking>>().load(),
                      child: Text(t.checkStatus),
                    ),
                  ],
                  if (b.status == BookingStatus.approved)
                    FilledButton(
                      onPressed: () =>
                          context.router.replace(PaymentRoute(booking: b)),
                      child: Text(t.payNow),
                    ),
                  if (b.status == BookingStatus.active)
                    FilledButton(
                      onPressed: () => _extend(context, b),
                      child: Text(t.extend),
                    ),
                  if (b.status == BookingStatus.upcoming ||
                      b.status == BookingStatus.active)
                    FilledButton(
                      onPressed: () => _open(
                        context,
                        HandoverRoute(
                          bookingId: id,
                          isReturn: b.status == BookingStatus.active,
                        ),
                      ),
                      child: Text(
                        b.status == BookingStatus.active
                            ? t.startReturn
                            : t.startPickup,
                      ),
                    ),
                  if (b.status == BookingStatus.completed)
                    FilledButton(
                      onPressed: () =>
                          _open(context, ReviewRoute(bookingId: id)),
                      child: Text(t.rateTrip),
                    ),
                  if (canCancel)
                    OutlinedButton(
                      onPressed: () => _cancel(context),
                      child: Text(t.cancelBooking),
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
      ),
    );
  }
}
