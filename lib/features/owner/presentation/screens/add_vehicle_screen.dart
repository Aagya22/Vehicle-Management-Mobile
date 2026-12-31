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
  DateTimeRange? _range;

  Future<void> _pickDates() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final range = await showDateRangePicker(
      context: context,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );
    if (range != null && mounted) setState(() => _range = range);
  }

  Future<bool> _preview(List<String> labels, Map<String, String> values) async {
    final t = context.l10n;
    final format = MaterialLocalizations.of(context);
    final yes = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(t.preview),
        scrollable: true,
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < _keys.length; i++)
              Text('${labels[i]}: ${values[_keys[i]]}'),
            Text(
              '${t.availability}: ${format.formatMediumDate(_range!.start)} - '
              '${format.formatMediumDate(_range!.end)}',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: Text(t.goBack),
          ),
          TextButton(
            onPressed: () => Navigator.pop(d, true),
            child: Text(t.submit),
          ),
        ],
      ),
    );
    return yes ?? false;
  }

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
                  OutlinedButton(
                    onPressed: _pickDates,
                    child: Text(
                      _range == null
                          ? t.availability
                          : '${MaterialLocalizations.of(context).formatMediumDate(_range!.start)} - '
                                '${MaterialLocalizations.of(context).formatMediumDate(_range!.end)}',
                    ),
                  ),
                  if (s.failed) Text(t.errorUnknown),
                  FilledButton(
                    onPressed:
                        s.busy ||
                            _photo == null ||
                            _document == null ||
                            _range == null
                        ? null
                        : () async {
                            if (!_form.currentState!.validate()) return;
                            final action = context.read<ActionCubit>();
                            final repo = context.read<OwnerRepository>();
                            final values = {
                              for (final e in _fields.entries)
                                e.key: e.value.text.trim(),
                              'availableFrom': _range!.start.toIso8601String(),
                              'availableTo': _range!.end.toIso8601String(),
                            };
                            if (!await _preview(labels, values)) return;
                            action.run(() async {
                              await repo.addVehicle(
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
