import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<void> bootstrap() async {
  // Initialize Flutter
  WidgetsFlutterBinding.ensureInitialized();

  // Configure system UI
  // await SystemUiConfig.configure();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // Initialize dependencies
  // final apiProvider = ApiProvider(
  //   baseUrl: AppConfig.baseUrl,
  // );

  // final authRepository = AuthRepository(
  //   apiProvider: apiProvider,
  //   secureStorage: SecureStorage(),
  // );

  // AuthSessionSync.configure(
  //   authRepository: authRepository,
  // );

  // Start application
  runApp(
    // SyauSathiApp(
    //   apiProvider: apiProvider,
    //   authRepository: authRepository,
    //   settingsCubit: AppSettingsCubit(),
    // ),
  );
}

class SawariApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
