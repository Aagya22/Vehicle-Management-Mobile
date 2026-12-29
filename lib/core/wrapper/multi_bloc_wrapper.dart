// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:sawari/common/settings/app_settings_cubit.dart';
//
// /// Global cubits only. Feature cubits are provided at screen level.
// class MultiBlocWrapper extends StatelessWidget {
//   final Widget child;
//   final AppSettingsCubit appSettingsCubit;
//
//   const MultiBlocWrapper({
//     super.key,
//     required this.child,
//     required this.appSettingsCubit,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider<AppSettingsCubit>.value(value: appSettingsCubit),
//         BlocProvider(
//           create: (c) => LogoutCubit(authRepository: c.read<AuthRepository>()),
//           lazy: true,
//         ),
//       ],
//       child: child,
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/common/settings/app_settings_cubit.dart';
import 'package:sawari/features/auth/data/auth_repository_impl.dart';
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
    ],
    child: child,
  );
}
