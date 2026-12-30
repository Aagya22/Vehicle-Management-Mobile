import 'package:talker_flutter/talker_flutter.dart';

final talker = TalkerFlutter.init();

abstract final class Log {
  static void i(String message) => talker.info(message);
  static void e(Object error, [StackTrace? stack]) =>
      talker.handle(error, stack);
}
