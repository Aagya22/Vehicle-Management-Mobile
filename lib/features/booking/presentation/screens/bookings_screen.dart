import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/booking/domain/booking_repository.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';
import 'package:sawari/features/booking/presentation/widget/booking_card.dart';

@RoutePage()
class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (c) =>
        LoadCubit<List<Booking>>(() => c.read<BookingRepository>().mine()),
    child: DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          actions: const [LanguageButton()],
          title: const Text('My bookings'),
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: context.l10n.upcoming),
              Tab(text: context.l10n.active),
              Tab(text: context.l10n.completed),
              Tab(text: context.l10n.cancelled),
            ],
          ),
        ),
        body: BlocBuilder<LoadCubit<List<Booking>>, Load<List<Booking>>>(
          builder: (context, state) {
            if (state.failed) {
              return Center(
                child: TextButton(
                  onPressed: () =>
                      context.read<LoadCubit<List<Booking>>>().load(),
                  child: Text(context.l10n.loadFailed),
                ),
              );
            }
            final all = state.data;
            if (all == null)
              return const Center(child: CircularProgressIndicator());
            return TabBarView(
              children: [
                for (final group in const [
                  [
                    BookingStatus.pending,
                    BookingStatus.approved,
                    BookingStatus.upcoming,
                  ],
                  [BookingStatus.active],
                  [BookingStatus.completed],
                  [BookingStatus.cancelled],
                ])
                  _list(context, [
                    for (final b in all)
                      if (group.contains(b.status)) b,
                  ]),
              ],
            );
          },
        ),
      ),
    ),
  );

  Widget _list(BuildContext context, List<Booking> items) => items.isEmpty
      ? Center(child: Text(context.l10n.noBookings))
      : ListView(
          padding: const EdgeInsets.all(AppMetrics.screenPadding),
          children: [for (final b in items) BookingCard(b)],
        );
}
