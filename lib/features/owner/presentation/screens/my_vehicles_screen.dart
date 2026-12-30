import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/owner/presentation/widget/owner_vehicle_list.dart';

@RoutePage()
class MyVehiclesScreen extends StatelessWidget {
  const MyVehiclesScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.myVehicles)),
    body: const OwnerVehicleList(),
  );
}
