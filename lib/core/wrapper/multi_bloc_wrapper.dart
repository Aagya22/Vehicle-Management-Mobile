import 'package:sawari/features/auth/data/auth_repository_impl.dart';
import 'package:sawari/features/settings/presentation/bloc/locale_cubit.dart';
import 'package:sawari/features/vehicle/presentation/bloc/favorites_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/common/settings/app_settings_cubit.dart';
import 'package:sawari/features/auth/presentation/bloc/logout_cubit.dart';

/// Global cubits only. Feature cubits are provided at screen level.
class MultiBlocWrapper extends StatelessWidget {
  const MultiBlocWrapper({
    super.key,
    required this.child,
    required this.settingsCubit,
  });

  final Widget child;
  final AppSettingsCubit settingsCubit;

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<AppSettingsCubit>.value(value: settingsCubit),
      BlocProvider(
        create: (c) => LogoutCubit(authRepository: c.read<AuthRepository>()),
      ),
      BlocProvider(create: (_) => FavoritesCubit()),
      BlocProvider(create: (_) => LocaleCubit()),
    ],
    child: child,
  );
}
