// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:sawari/common/settings/app_settings_cubit.dart';
// import 'package:sawari/core/navigation/app_router.dart';
// import 'package:sawari/core/system_ui/system_ui_config.dart';
// import 'package:sawari/core/wrapper/multi_repository_wrapper.dart';
// import 'package:sawari/l10n/app_localizations.dart';
//
// Future<void> bootstrap() async {
//   // Initialize Flutter
//   WidgetsFlutterBinding.ensureInitialized();
//
//   await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
//
//   // Start application
//   runApp(SawariApp(appSetting: AppSettingsCubit()));
// }
//
// class SawariApp extends StatelessWidget {
//   final AppSettingsCubit appSetting;
//   const SawariApp({super.key, required this.appSetting});
//
//   static final AppRouter _appRouter = AppRouter();
//   @override
//   Widget build(BuildContext context) {
//     return MultiRepositoryWrapper(
//       child: BlocProvider<AppSettingsCubit>.value(
//         value: appSetting,
//         child: BlocBuilder<AppSettingsCubit, AppSettingsState>(
//           builder: ((context, setting) => MaterialApp.router(
//             locale: setting.effectiveLocale,
//             supportedLocales: AppSettingsCubit.supportedLocales,
//             localizationsDelegates: AppLocalizations.localizationsDelegates,
//             routerConfig: _appRouter.config(),
//             builder: (context, child) {
//               // US-21 text size: scale on top of the user's OS setting.
//               final media = MediaQuery.of(context);
//               final scaled = MediaQuery(
//                 data: media.copyWith(
//                   textScaler: TextScaler.linear(
//                     media.textScaler.scale(1) * setting.textSize.scale,
//                   ),
//                 ),
//                 child: Column(
//                   children: [Expanded(child: child ?? const SizedBox.shrink())],
//                 ),
//               );
//               return SystemUiConfig.materialBuilder(context, scaled);
//             },
//           )),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sawari/common/settings/app_settings_cubit.dart';
import 'package:sawari/core/api/api_provider.dart';
import 'package:sawari/core/config/config.dart';
import 'package:sawari/core/navigation/app_navigator.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/storage/secure_storage.dart';
import 'package:sawari/core/system_ui/system_ui_config.dart';
import 'package:sawari/core/theme/app_theme.dart';
import 'package:sawari/core/utils/toast_message_util.dart';
import 'package:sawari/core/wrapper/multi_bloc_wrapper.dart';
import 'package:sawari/core/wrapper/multi_repository_wrapper.dart';
import 'package:sawari/core/wrapper/update_wrapper.dart';
import 'package:sawari/features/auth/data/auth_repository_impl.dart';
import 'package:sawari/features/auth/services/auth_session_sync.dart';
import 'package:sawari/l10n/app_localizations.dart';

Future<void> bootstrap(Environment environment) async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemUiConfig.configure();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  AppConfig.setEnvironment(environment);
  final env = AppConfig.currentEnv!;

  final apiProvider = ApiProvider(baseUrl: env.baseUrl);
  final authRepository = AuthRepository(
    apiProvider: apiProvider,
    secureStorage: SecureStorage(),
  );
  AuthSessionSync.configure(authRepository: authRepository);
  await authRepository.restoreSession();

  runApp(
    SawariApp(
      env: env,
      apiProvider: apiProvider,
      authRepository: authRepository,
      settingsCubit: AppSettingsCubit(),
    ),
  );
}

class SawariApp extends StatelessWidget {
  const SawariApp({
    super.key,
    required this.env,
    required this.apiProvider,
    required this.authRepository,
    required this.settingsCubit,
  });

  final Env env;
  final ApiProvider apiProvider;
  final AuthRepository authRepository;
  final AppSettingsCubit settingsCubit;

  static final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    AppNavigator.init(_appRouter.navigatorKey);

    return MultiRepositoryWrapper(
      env: env,
      apiProvider: apiProvider,
      authRepository: authRepository,
      child: MultiBlocWrapper(
        settingsCubit: settingsCubit,
        child: UpdateWrapper(
          child: BlocBuilder<AppSettingsCubit, AppSettingsState>(
            builder: (context, settings) => MaterialApp.router(
              title: env.appName,
              debugShowCheckedModeBanner: false,
              scaffoldMessengerKey: ToastMessageUtils.messengerKey,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: ThemeMode.light,
              locale: settings.effectiveLocale,
              supportedLocales: AppSettingsCubit.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              routerConfig: _appRouter.config(),
              builder: (context, child) {
                final media = MediaQuery.of(context);
                final scaled = MediaQuery(
                  data: media.copyWith(
                    textScaler: TextScaler.linear(
                      media.textScaler.scale(1) * settings.textSize.scale,
                    ),
                  ),
                  child: child ?? const SizedBox.shrink(),
                );
                return SystemUiConfig.materialBuilder(context, scaled);
              },
            ),
          ),
        ),
      ),
    );
  }
}
