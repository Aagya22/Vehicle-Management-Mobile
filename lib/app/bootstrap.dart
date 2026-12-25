import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/common/settings/app_settings_cubit.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/wrapper/multi_repository_wrapper.dart';
import 'package:sawari/l10n/app_localizations.dart';

Future<void> bootstrap() async {
  // Initialize Flutter
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // Start application
  runApp(SawariApp(appSetting: AppSettingsCubit()));
}

class SawariApp extends StatelessWidget {
  final AppSettingsCubit appSetting;
  const SawariApp({super.key, required this.appSetting});

  static final AppRouter _appRouter = AppRouter();
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryWrapper(
      child: BlocProvider<AppSettingsCubit>.value(
        value: appSetting,
        child: BlocBuilder<AppSettingsCubit, AppSettingsState>(
          builder: ((context, setting) => MaterialApp.router(
            locale: setting.effectiveLocale,
            supportedLocales: AppSettingsCubit.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            routerConfig: _appRouter.config(),
          )),
        ),
      ),
    );
  }
}
