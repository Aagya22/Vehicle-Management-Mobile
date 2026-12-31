import 'package:sawari/core/utils/terms.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';
import 'package:sawari/features/vehicle/domain/vehicle_repository.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';
import 'package:sawari/features/vehicle/presentation/widget/vehicle_card.dart';

@RoutePage()
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.type});
  final String? type;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late String? _type = widget.type;
  String? _gear;
  int? _max;
  bool _cheapest = false;
  late final _cubit = LoadCubit<List<Vehicle>>(_request);

  Future<List<Vehicle>> _request() => context.read<VehicleRepository>().search(
    VehicleFilter(
      type: _type,
      transmission: _gear,
      maxPrice: _max,
      cheapestFirst: _cheapest,
    ),
  );

  @override
  void didUpdateWidget(SearchScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.type != widget.type) _apply(() => _type = widget.type);
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  void _apply(VoidCallback change) {
    setState(change);
    _cubit.load(_request);
  }

  Widget _pick(
    String label,
    String? value,
    List<String> options,
    void Function(String?) set,
  ) => DropdownButton<String?>(
    value: value,
    hint: Text(label),
    items: [
      DropdownMenuItem(value: null, child: Text('${context.l10n.any} $label')),
      for (final o in options)
        DropdownMenuItem(value: o, child: Text(term(context, o))),
    ],
    onChanged: (v) => _apply(() => set(v)),
  );

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    value: _cubit,
    child: Scaffold(
      appBar: AppBar(
        actions: const [LanguageButton()],
        title: Text(context.l10n.navExplore),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Wrap(
              spacing: 16,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _pick(context.l10n.vehicleType, _type, [
                  'Car',
                  'SUV',
                  'Jeep',
                  'Bike',
                ], (v) => _type = v),
                _pick(context.l10n.transmission, _gear, [
                  'Manual',
                  'Automatic',
                ], (v) => _gear = v),
                DropdownButton<int?>(
                  value: _max,
                  hint: Text(context.l10n.maxPrice),
                  items: [
                    DropdownMenuItem(
                      value: null,
                      child: Text(context.l10n.anyPrice),
                    ),
                    for (final price in [3000, 5000, 8000, 10000])
                      DropdownMenuItem(
                        value: price,
                        child: Text('≤ ${npr(price)}'),
                      ),
                  ],
                  onChanged: (v) => _apply(() => _max = v),
                ),
                FilterChip(
                  label: Text(context.l10n.cheapest),
                  selected: _cheapest,
                  onSelected: (v) => _apply(() => _cheapest = v),
                ),
              ],
            ),
            const Expanded(child: VehicleList()),
          ],
        ),
      ),
    ),
  );
}
