import 'package:sawari/core/utils/toast_message_util.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/owner/domain/owner_repository.dart';
import 'package:sawari/features/booking/presentation/bloc/action_cubit.dart';
import 'package:sawari/features/booking/presentation/widget/photo_field.dart';

@RoutePage()
class AddVehicleScreen extends StatefulWidget {
  const AddVehicleScreen({super.key});

  @override
  State<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  static const _keys = [
    'name',
    'type',
    'year',
    'registration',
    'transmission',
    'fuel',
    'seats',
    'pricePerDay',
    'deposit',
    'pickup',
    'policies',
  ];
  static const _numbers = {'year', 'seats', 'pricePerDay', 'deposit'};
  final _form = GlobalKey<FormState>();
  final _fields = {for (final k in _keys) k: TextEditingController()};
  String? _photo, _document;

  @override
  void dispose() {
    for (final c in _fields.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final labels = [
      t.vehicleName,
      t.vehicleType,
      t.year,
      t.registration,
      t.transmission,
      t.fuel,
      t.seats,
      t.perDay,
      t.deposit,
      t.pickupPlace,
      t.policies,
    ];
    return BlocProvider(
      create: (_) => ActionCubit(),
      child: BlocConsumer<ActionCubit, ActionState>(
        listener: (context, s) {
          if (s.result == null) return;
          ToastMessageUtils.success(t.submitted);
          context.router.maybePop();
        },
        builder: (context, s) => Scaffold(
          appBar: AppBar(
            actions: const [LanguageButton()],
            title: Text(t.addVehicle),
          ),
          body: Form(
            key: _form,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppMetrics.screenPadding),
              child: Column(
                children: [
                  for (var i = 0; i < _keys.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppMetrics.fieldGap,
                      ),
                      child: TextFormField(
                        controller: _fields[_keys[i]],
                        keyboardType: _numbers.contains(_keys[i])
                            ? TextInputType.number
                            : null,
                        decoration: InputDecoration(labelText: labels[i]),
                        validator: (v) {
                          final text = (v ?? '').trim();
                          final bad =
                              text.isEmpty ||
                              (_numbers.contains(_keys[i]) &&
                                  int.tryParse(text) == null);
                          return bad ? t.required : null;
                        },
                      ),
                    ),
                  PhotoField(
                    label: t.vehiclePhoto,
                    path: _photo,
                    onPicked: (p) => setState(() => _photo = p),
                  ),
                  PhotoField(
                    label: t.bluebook,
                    path: _document,
                    onPicked: (p) => setState(() => _document = p),
                  ),
                  if (s.failed) Text(t.errorUnknown),
                  FilledButton(
                    onPressed: s.busy || _photo == null || _document == null
                        ? null
                        : () {
                            if (!_form.currentState!.validate()) return;
                            final values = {
                              for (final e in _fields.entries)
                                e.key: e.value.text.trim(),
                            };
                            context.read<ActionCubit>().run(() async {
                              await context.read<OwnerRepository>().addVehicle(
                                values,
                                _photo!,
                                _document!,
                              );
                              return true;
                            });
                          },
                    child: Text(t.submit),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
