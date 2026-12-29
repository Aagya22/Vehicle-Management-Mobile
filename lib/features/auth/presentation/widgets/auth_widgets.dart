import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/auth/domain/entities.dart';
import 'package:sawari/features/auth/presentation/bloc/auth_form_cubits.dart';
import 'package:sawari/l10n/app_localizations.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}

class AuthField extends StatelessWidget {
  const AuthField({
    super.key,
    required this.controller,
    required this.label,
    required this.isValid,
    required this.error,
    this.obscure = false,
    this.keyboard,
    this.autofill,
  });
  final TextEditingController controller;
  final String label;
  final bool Function(String) isValid;
  final String error;
  final bool obscure;
  final TextInputType? keyboard;
  final String? autofill;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppMetrics.fieldGap),
    child: TextFormField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboard,
      autofillHints: autofill == null ? null : [autofill!],
      decoration: InputDecoration(labelText: label),
      validator: (v) => isValid(v ?? '') ? null : error,
    ),
  );
}

/// Submit button with loading state and the server error above it.
class SubmitButton extends StatelessWidget {
  const SubmitButton({super.key, required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AuthFormCubit>().state;
    final t = context.l10n;
    final message = switch (state.failure) {
      AuthFailureType.invalidCredentials => t.errorCredentials,
      AuthFailureType.emailTaken => t.errorEmailTaken,
      AuthFailureType.network => t.errorNetwork,
      AuthFailureType.unknown => t.errorUnknown,
      null => null,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (message != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              message,
              style: const TextStyle(color: AppColors.destructive),
            ),
          ),
        FilledButton(
          onPressed: state.loading ? null : onPressed,
          child: state.loading
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(label),
        ),
      ],
    );
  }
}
