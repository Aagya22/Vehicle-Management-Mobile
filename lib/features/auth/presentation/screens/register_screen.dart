import 'package:sawari/features/auth/data/auth_repository_impl.dart';
import 'package:sawari/features/auth/domain/entities.dart';
import 'package:sawari/features/auth/presentation/bloc/auth_form_cubits.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:sawari/core/navigation/home_route.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/theme/app_colors.dart';

@RoutePage()
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  UserRole _role = UserRole.customer;

  @override
  void dispose() {
    _name.dispose();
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
                        t.createAccount,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 24),
                      AuthField(
                        controller: _name,
                        label: t.fullName,
                        isValid: AuthRules.name,
                        error: t.invalidName,
                        autofill: AutofillHints.name,
                      ),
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
                        isValid: AuthRules.password,
                        error: t.shortPassword,
                        obscure: true,
                        autofill: AutofillHints.newPassword,
                      ),
                      SegmentedButton<UserRole>(
                        segments: [
                          ButtonSegment(
                            value: UserRole.customer,
                            label: Text(t.roleCustomer),
                          ),
                          ButtonSegment(
                            value: UserRole.owner,
                            label: Text(t.roleUser),
                          ),
                        ],
                        selected: {_role},
                        onSelectionChanged: (s) =>
                            setState(() => _role = s.first),
                      ),
                      const SizedBox(height: 24),
                      Builder(
                        builder: (context) => SubmitButton(
                          label: t.createAccount,
                          onPressed: () {
                            if (_form.currentState!.validate()) {
                              context.read<AuthFormCubit>().register(
                                _name.text,
                                _email.text,
                                _password.text,
                                _role,
                              );
                            }
                          },
                        ),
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
