import 'package:shared_preferences/shared_preferences.dart';

class OnboardingRepository {
  static const _key = 'onboarding_seen';

  Future<bool> isSeen() async =>
      (await SharedPreferences.getInstance()).getBool(_key) ?? false;

  Future<void> markSeen() async {
    await (await SharedPreferences.getInstance()).setBool(_key, true);
  }
}
