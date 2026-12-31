import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/booking/domain/booking_repository.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:sawari/features/profile/data/profile_repository.dart';
import 'package:sawari/features/booking/presentation/widget/photo_field.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';
import 'package:sawari/features/booking/presentation/bloc/action_cubit.dart';

@RoutePage()
class BookingFormScreen extends StatefulWidget {
  const BookingFormScreen({super.key, required this.vehicle});
  final Vehicle vehicle;

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  DateTimeRange? _range;
  bool _agreed = false;
  String? _licence, _idCard;

  Future<void> _pickDates() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final range = await showDateRangePicker(
      context: context,
      firstDate: today,
      lastDate: today.add(const Duration(days: 180)),
    );
    if (range != null && mounted) setState(() => _range = range);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final v = widget.vehicle;
    final range = _range;
    final days = range == null ? 0 : range.duration.inDays.clamp(1, 180);
    final rent = days * v.pricePerDay;
    final format = MaterialLocalizations.of(context);
    return BlocProvider(
      create: (_) => ActionCubit(),
      child: BlocConsumer<ActionCubit, ActionState>(
        listener: (context, s) {
          if (s.result case final Booking b)
            context.router.replace(BookingStatusRoute(id: b.id));
        },
        builder: (context, s) => Scaffold(
          appBar: AppBar(
            actions: const [LanguageButton()],
            title: Text(t.bookVehicle),
          ),
          body: ListView(
            padding: const EdgeInsets.all(AppMetrics.screenPadding),
            children: [
              Text(v.name, style: Theme.of(context).textTheme.headlineSmall),
              OutlinedButton(
                onPressed: _pickDates,
                child: Text(
                  range == null
                      ? t.chooseDates
                      : '${format.formatMediumDate(range.start)} - ${format.formatMediumDate(range.end)}',
                ),
              ),
              if (range != null) ...[
                ListTile(title: Text(t.rent), trailing: Text(npr(rent))),
                ListTile(
                  title: Text(t.deposit),
                  trailing: Text(npr(v.deposit)),
                ),
                ListTile(
                  title: Text(t.total),
                  trailing: Text(npr(rent + v.deposit)),
                ),
              ],
              PhotoField(
                label: t.licence,
                path: _licence,
                onPicked: (p) => setState(() => _licence = p),
              ),
              PhotoField(
                label: t.idCard,
                path: _idCard,
                onPicked: (p) => setState(() => _idCard = p),
              ),
              CheckboxListTile(
                value: _agreed,
                title: Text(t.acceptPolicies),
                onChanged: (x) => setState(() => _agreed = x ?? false),
              ),
              if (s.failed) Text(t.errorUnknown),
              FilledButton(
                onPressed:
                    range == null ||
                        !_agreed ||
                        _licence == null ||
                        _idCard == null ||
                        s.busy
                    ? null
                    : () => context.read<ActionCubit>().run(() async {
                        final profile = context.read<ProfileRepository>();
                        final bookings = context.read<BookingRepository>();
                        await profile.uploadDocument('licence', _licence!);
                        await profile.uploadDocument('identity', _idCard!);
                        return bookings.create(
                          v.id,
                          v.name,
                          range.start,
                          range.end,
                          rent + v.deposit,
                        );
                      }),
                child: Text(t.sendRequest),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
