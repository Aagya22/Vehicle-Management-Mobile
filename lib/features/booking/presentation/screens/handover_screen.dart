import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/booking/domain/booking_repository.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/booking/presentation/bloc/action_cubit.dart';
import 'package:sawari/features/booking/presentation/widget/photo_field.dart';
import 'package:image_picker/image_picker.dart';

@RoutePage()
class HandoverScreen extends StatefulWidget {
  const HandoverScreen({
    super.key,
    required this.bookingId,
    required this.isReturn,
  });
  final String bookingId;
  final bool isReturn;

  @override
  State<HandoverScreen> createState() => _HandoverScreenState();
}

class _HandoverScreenState extends State<HandoverScreen> {
  final _checked = <int>{};
  final _odometer = TextEditingController();
  String _fuel = 'full';
  String? _photo;

  @override
  void dispose() {
    _odometer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final checks = [t.checkDocs, t.checkKeys, t.checkCondition];
    final km = int.tryParse(_odometer.text);
    final ready =
        _checked.length == checks.length && km != null && _photo != null;
    return BlocProvider(
      create: (_) => ActionCubit(),
      child: BlocConsumer<ActionCubit, ActionState>(
        listener: (context, s) {
          if (s.result != null) context.router.maybePop();
        },
        builder: (context, s) => Scaffold(
          appBar: AppBar(
            actions: const [LanguageButton()],
            title: Text(widget.isReturn ? t.startReturn : t.startPickup),
          ),
          body: ListView(
            padding: const EdgeInsets.all(AppMetrics.screenPadding),
            children: [
              for (var i = 0; i < checks.length; i++)
                CheckboxListTile(
                  title: Text(checks[i]),
                  value: _checked.contains(i),
                  onChanged: (v) =>
                      setState(() => v! ? _checked.add(i) : _checked.remove(i)),
                ),
              PhotoField(
                label: t.conditionPhoto,
                path: _photo,
                source: ImageSource.camera,
                onPicked: (p) => setState(() => _photo = p),
              ),
              TextField(
                controller: _odometer,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: t.odometer),
                onChanged: (_) => setState(() {}),
              ),
              Text(t.fuel),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: 'quarter', label: Text(t.quarter)),
                  ButtonSegment(value: 'half', label: Text(t.half)),
                  ButtonSegment(value: 'full', label: Text(t.full)),
                ],
                selected: {_fuel},
                onSelectionChanged: (v) => setState(() => _fuel = v.first),
              ),
              if (widget.isReturn) Text(t.settlementNote),
              if (s.failed) Text(t.errorUnknown),
              FilledButton(
                onPressed: !ready || s.busy
                    ? null
                    : () => context.read<ActionCubit>().run(() async {
                        await context.read<BookingRepository>().handover(
                          widget.bookingId,
                          isReturn: widget.isReturn,
                          odometer: km!,
                          fuel: _fuel,
                          photo: _photo!,
                        );
                        return true;
                      }),
                child: Text(t.confirm),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
