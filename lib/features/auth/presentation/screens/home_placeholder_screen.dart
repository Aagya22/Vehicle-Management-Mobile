import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/features/auth/presentation/bloc/logout_cubit.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';

@RoutePage()
class HomePlaceholderScreen extends StatelessWidget {
  const HomePlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocListener<LogoutCubit, LogoutStatus>(
    listener: (context, status) {
      if (status == LogoutStatus.done)
        context.router.replaceAll([const LoginRoute()]);
    },
    child: Scaffold(
      appBar: AppBar(title: const Text('SAWARI')),
      body: Center(
        child: TextButton(
          onPressed: () => context.read<LogoutCubit>().logout(),
          child: Text(context.l10n.logOut),
        ),
      ),
    ),
  );
}
