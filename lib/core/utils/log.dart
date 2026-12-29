import 'dart:developer' as developer;

abstract final class Log {
  static void e(Object error, [StackTrace? stack]) =>
      developer.log('$error', name: 'SAWARI', level: 1000, stackTrace: stack);
}
