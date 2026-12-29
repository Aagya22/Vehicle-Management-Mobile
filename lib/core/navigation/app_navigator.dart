import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/utils/toast_message_util.dart';

/// Central navigation service (engagement-app pattern).
/// Navigate with `AppNavigator.push(const HomeRoute())` — not context.router —
/// so non-widget layers (e.g. the Dio interceptor) can navigate too.
class AppNavigator {
  AppNavigator._();

  static GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  static void init(GlobalKey<NavigatorState> navKey) {
    _navigatorKey = navKey;
    ToastMessageUtils.attach(navKey);
  }

  static GlobalKey<NavigatorState> get navigationKey => _navigatorKey;

  static BuildContext get context {
    final overlay = _navigatorKey.currentState?.overlay;
    if (overlay == null) throw StateError('Navigator is not ready yet');
    return overlay.context;
  }

  static Future<void> _ready() async {
    for (var i = 0; i < 20; i++) {
      if (_navigatorKey.currentState?.overlay != null) return;
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
  }

  static void toLogin() {
    final context = _navigatorKey.currentContext;
    if (context != null) context.router.root.replaceAll([const LoginRoute()]);
  }

  static Future<T?> push<T extends Object?>(PageRouteInfo route) =>
      context.router.push<T>(route);

  static Future<T?> replace<T extends Object?>(PageRouteInfo route) async {
    await _ready();
    return context.router.replace<T>(route);
  }

  static Future<T?> pushAndClearStack<T extends Object?>(
    PageRouteInfo route,
  ) async {
    await _ready();
    return context.router.pushAndPopUntil<T>(route, predicate: (_) => false);
  }

  static Future<bool> pop<T extends Object?>([T? result]) =>
      context.router.maybePop(result);

  static void popUntilRoot() => context.router.popUntilRoot();

  static bool canPop() => context.router.canPop();

  static String? get currentRouteName => context.router.current.name;
}
