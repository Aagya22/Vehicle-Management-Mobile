import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/features/settings/presentation/bloc/locale_cubit.dart';

/// Switches between English and Nepali. Placed at the top right of each screen.
class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    final nepali = Localizations.localeOf(context).languageCode == 'ne';
    return TextButton.icon(
      icon: const Icon(Icons.language, size: 18),
      label: Text(nepali ? 'English' : 'नेपाली'),
      onPressed: () => context.read<LocaleCubit>().select(nepali ? 'en' : 'ne'),
    );
  }
}
