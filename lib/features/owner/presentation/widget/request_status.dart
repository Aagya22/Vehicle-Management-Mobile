import 'package:flutter/material.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';

String requestStatus(BuildContext context, String status) => switch (status) {
  'pending' => context.l10n.pending,
  'approved' => context.l10n.approved,
  'paid' => context.l10n.confirmed,
  'active' => context.l10n.active,
  'returned' => context.l10n.completed,
  _ => context.l10n.rejected,
};
