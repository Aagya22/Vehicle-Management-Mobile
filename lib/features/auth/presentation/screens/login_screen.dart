import 'package:sawari/features/auth/data/auth_repository_impl.dart';
import 'package:sawari/features/auth/domain/entities.dart';
import 'package:sawari/features/auth/presentation/bloc/auth_form_cubits.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:sawari/core/navigation/home_route.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/theme/app_colors.dart';

@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return BlocProvider(
      create: (context) =>
          AuthFormCubit(authRepository: context.read<AuthRepository>()),
      child: BlocListener<AuthFormCubit, AuthFormState>(
        listener: (context, s) {
          if (s.success)
            context.router.replaceAll([
              homeRoute(context.read<AuthRepository>()),
            ]);
        },
        child: Scaffold(
          appBar: AppBar(actions: const [LanguageButton()]),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppMetrics.authPadding),
              child: Form(
                key: _form,
                child: AutofillGroup(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        t.welcomeBack,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 24),
                      AuthField(
                        controller: _email,
                        label: t.email,
                        isValid: AuthRules.email,
                        error: t.invalidEmail,
                        keyboard: TextInputType.emailAddress,
                        autofill: AutofillHints.email,
                      ),
                      AuthField(
                        controller: _password,
                        label: t.password,
                        isValid: (v) => v.isNotEmpty,
                        error: t.passwordRequired,
                        obscure: true,
                        autofill: AutofillHints.password,
                      ),
                      Builder(
                        builder: (context) => SubmitButton(
                          label: t.logIn,
                          onPressed: () {
                            if (_form.currentState!.validate()) {
                              context.read<AuthFormCubit>().login(
                                _email.text,
                                _password.text,
                              );
                            }
                          },
                        ),
                      ),
                      TextButton(
                        onPressed: () =>
                            context.router.push(const RegisterRoute()),
                        child: Text(t.createAccount),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
