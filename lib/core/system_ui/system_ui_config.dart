import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sawari/core/theme/theme_colors.dart';

/// Centralized Android/iOS system UI (status + navigation bar) configuration.
/// System bars stay transparent; screen-level SafeAreas handle the insets.
class SystemUiConfig {
  SystemUiConfig._();

  static const SystemUiOverlayStyle defaultOverlay = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarDividerColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.dark,
    systemNavigationBarContrastEnforced: false,
  );

  /// Pine headers: light status icons only.
  static final SystemUiOverlayStyle lightStatusOverlay = defaultOverlay
      .copyWith(
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      );

  static Future<void> configure() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    apply();
  }

  static void apply([SystemUiOverlayStyle style = defaultOverlay]) {
    SystemChrome.setSystemUIOverlayStyle(style);
  }

  static Widget materialBuilder(BuildContext context, Widget? child) =>
      _SystemUiHost(child: child ?? const SizedBox.shrink());
}

class _SystemUiHost extends StatefulWidget {
  const _SystemUiHost({required this.child});

  final Widget child;

  @override
  State<_SystemUiHost> createState() => _SystemUiHostState();
}

class _SystemUiHostState extends State<_SystemUiHost>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    SystemUiConfig.apply();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) SystemUiConfig.apply();
  }

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiConfig.defaultOverlay,
    child: ColoredBox(
      color: ThemeColors.pageBackGroundColor,
      child: widget.child,
    ),
  );
}
