import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';

@RoutePage()
class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.earnings)),
    body: Center(child: Text(context.l10n.soon)),
  );
}
