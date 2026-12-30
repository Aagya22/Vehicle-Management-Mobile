import 'dart:ui';

import 'package:sawari/core/api/api_provider.dart';
import 'package:sawari/core/theme/app_theme.dart';
import 'package:sawari/core/utils/toast_message_util.dart';
import 'package:sawari/features/auth/data/auth_repository_impl.dart';
import 'package:sawari/features/auth/services/auth_session_sync.dart';
import 'package:talker_bloc_logger/talker_bloc_logger.dart';
import 'package:sawari/core/utils/log.dart';
import 'package:sawari/features/settings/presentation/bloc/locale_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sawari/common/settings/app_settings_cubit.dart';
import 'package:sawari/core/config/config.dart';
import 'package:sawari/core/navigation/app_navigator.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/storage/secure_storage.dart';
import 'package:sawari/core/system_ui/system_ui_config.dart';
import 'package:sawari/core/wrapper/multi_bloc_wrapper.dart';
import 'package:sawari/core/wrapper/multi_repository_wrapper.dart';
import 'package:sawari/core/wrapper/update_wrapper.dart';
import 'package:sawari/l10n/app_localizations.dart';

Future<void> bootstrap(Environment environment) async {
  WidgetsFlutterBinding.ensureInitialized();
  FlutterError.onError = (details) =>
      talker.handle(details.exception, details.stack);
  PlatformDispatcher.instance.onError = (error, stack) {
    talker.handle(error, stack);
    return true;
  };
  Bloc.observer = TalkerBlocObserver(
    talker: talker,
    settings: const TalkerBlocLoggerSettings(printStateFullData: false),
  );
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
              locale:
                  context.watch<LocaleCubit>().state ??
                  settings.effectiveLocale,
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
