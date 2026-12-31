import 'package:sawari/core/utils/toast_message_util.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';
import 'package:sawari/features/booking/presentation/bloc/action_cubit.dart';
import 'package:sawari/features/owner/domain/owner_repository.dart';
import 'package:sawari/features/owner/presentation/widget/request_status.dart';
import 'package:sawari/features/booking/presentation/widget/photo_field.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';
import 'package:image_picker/image_picker.dart';

@RoutePage()
class OwnerBookingScreen extends StatefulWidget {
  const OwnerBookingScreen({super.key, required this.id});
  final String id;

  @override
  State<OwnerBookingScreen> createState() => _OwnerBookingScreenState();
}

class _OwnerBookingScreenState extends State<OwnerBookingScreen> {
  String? _photo;

  Future<void> _decide(BuildContext context, bool accept) async {
    final t = context.l10n;
    final action = context.read<ActionCubit>();
    final repo = context.read<OwnerRepository>();
    final yes = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(accept ? t.acceptAsk : t.rejectAsk),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: Text(t.goBack),
          ),
          TextButton(
            onPressed: () => Navigator.pop(d, true),
            child: Text(accept ? t.accept : t.reject),
          ),
        ],
      ),
    );
    if (yes ?? false) {
      await action.run(() async {
        await repo.decide(widget.id, accept);
        return true;
      });
    }
  }

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (c) => LoadCubit<OwnerRequest>(
          () => c.read<OwnerRepository>().request(widget.id),
        ),
      ),
      BlocProvider(create: (_) => ActionCubit()),
    ],
    child: BlocListener<ActionCubit, ActionState>(
      listener: (context, a) {
        if (a.failed) ToastMessageUtils.error(context.l10n.errorUnknown);
        if (a.result != null) context.read<LoadCubit<OwnerRequest>>().load();
      },
      child: Scaffold(
        appBar: AppBar(
          actions: const [LanguageButton()],
          title: Text(context.l10n.bookingStatus),
        ),
        body: BlocBuilder<LoadCubit<OwnerRequest>, Load<OwnerRequest>>(
          builder: (context, s) {
            final t = context.l10n;
            final load = context.read<LoadCubit<OwnerRequest>>();
            if (s.failed) {
              return Center(
                child: TextButton(onPressed: load.load, child: Text(t.retry)),
              );
            }
            final r = s.data;
            if (r == null) {
              return const Center(child: CircularProgressIndicator());
            }
            final dates = MaterialLocalizations.of(context);
            final handover = r.status == 'paid' || r.status == 'active';
            return ListView(
              padding: const EdgeInsets.all(AppMetrics.screenPadding),
              children: [
                ListTile(
                  title: Text(r.customer),
                  subtitle: const Text('98XXXXXXXX'),
                ),
                ListTile(
                  title: Text(r.vehicleName),
                  subtitle: Text(
                    '${dates.formatMediumDate(r.from)} - '
                    '${dates.formatMediumDate(r.to)}',
                  ),
                ),
                ListTile(title: Text(t.total), trailing: Text(npr(r.amount))),
                ListTile(
                  title: Text(t.bookingStatus),
                  trailing: Text(requestStatus(context, r.status)),
                ),
                if (r.status == 'pending') ...[
                  FilledButton(
                    onPressed: () => _decide(context, true),
                    child: Text(t.accept),
                  ),
                  OutlinedButton(
                    onPressed: () => _decide(context, false),
                    child: Text(t.reject),
                  ),
                ],
                if (r.status == 'approved')
                  OutlinedButton(
                    onPressed: load.load,
                    child: Text(t.checkStatus),
                  ),
                if (handover) ...[
                  PhotoField(
                    label: t.conditionPhoto,
                    path: _photo,
                    source: ImageSource.camera,
                    onPicked: (p) => setState(() => _photo = p),
                  ),
                  FilledButton(
                    onPressed: _photo == null
                        ? null
                        : () {
                            final photo = _photo!;
                            setState(() => _photo = null);
                            context.read<ActionCubit>().run(() async {
                              await context
                                  .read<OwnerRepository>()
                                  .recordHandover(
                                    widget.id,
                                    isReturn: r.status == 'active',
                                    photo: photo,
                                  );
                              return true;
                            });
                          },
                    child: Text(
                      r.status == 'active' ? t.recordReturn : t.recordHandover,
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    ),
  );
}
