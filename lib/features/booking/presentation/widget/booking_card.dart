import 'package:auto_route/auto_route.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/booking/domain/booking_repository.dart';

class BookingCard extends StatelessWidget {
  const BookingCard(this.booking, {super.key, this.tappable = true});
  final bool tappable;
  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final (label, bg, fg) = switch (booking.status) {
      BookingStatus.pending => (
        context.l10n.pending,
        AppColors.warningTint,
        AppColors.warningText,
      ),
      BookingStatus.approved => (
        context.l10n.approved,
        AppColors.successTint,
        AppColors.successText,
      ),
      BookingStatus.upcoming => (
        context.l10n.confirmed,
        AppColors.successTint,
        AppColors.successText,
      ),
      BookingStatus.active => (
        context.l10n.active,
        AppColors.successTint,
        AppColors.successText,
      ),
      BookingStatus.completed => (
        context.l10n.completed,
        AppColors.neutralTint,
        AppColors.slate,
      ),
      BookingStatus.cancelled => (
        context.l10n.cancelled,
        AppColors.errorTint,
        AppColors.destructive,
      ),
    };
    final dates = MaterialLocalizations.of(context);
    return Card(
      child: ListTile(
        onTap: tappable
            ? () => context.router.push(BookingStatusRoute(id: booking.id))
            : null,
        title: Text(booking.vehicleName),
        subtitle: Text(
          '${dates.formatMediumDate(booking.from)} to '
          '${dates.formatMediumDate(booking.to)}',
        ),
        trailing: Chip(
          label: Text(label, style: TextStyle(color: fg)),
          backgroundColor: bg,
          side: BorderSide.none,
        ),
      ),
    );
  }
}
