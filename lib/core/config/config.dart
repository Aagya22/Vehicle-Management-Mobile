const useMocks = bool.fromEnvironment('USE_MOCKS', defaultValue: true);

enum Environment { production, staging, dev, local }

class Env {
  const Env({required this.appName, required this.baseUrl});
  final String appName;
  final String baseUrl;
}

abstract final class AppConfig {
  static Env? currentEnv;

  // TODO: replace the example hosts with your real API URLs.
  static void setEnvironment(Environment environment) {
    currentEnv = switch (environment) {
      Environment.production => const Env(
        appName: 'SAWARI',
        baseUrl: 'https://api.example.com',
      ),
      Environment.staging => const Env(
        appName: 'SAWARI Staging',
        baseUrl: 'https://staging.example.com',
      ),
      Environment.dev => const Env(
        appName: 'SAWARI Dev',
        baseUrl: 'https://dev.example.com',
      ),
      Environment.local => const Env(
        appName: 'SAWARI Local',
        baseUrl: 'http://10.0.2.2:3000',
      ),
    };
  }
}
