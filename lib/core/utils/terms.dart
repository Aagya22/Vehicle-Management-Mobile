import 'package:flutter/material.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';

/// Translates fixed values from the server. Unknown values are shown as they are.
String term(BuildContext context, String value) => switch (value) {
  'Car' => context.l10n.car,
  'SUV' => context.l10n.suv,
  'Jeep' => context.l10n.jeep,
  'Bike' => context.l10n.bike,
  'Manual' => context.l10n.manual,
  'Automatic' => context.l10n.automatic,
  'Petrol' => context.l10n.petrol,
  'Diesel' => context.l10n.diesel,
  'Electric' => context.l10n.electric,
  _ => value,
};
