import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:sawari/core/utils/toast_message_util.dart';
import 'package:upgrader/upgrader.dart';
import 'package:sawari/core/navigation/app_navigator.dart';
import 'package:sawari/core/utils/log.dart';

class UpdateWrapper extends StatefulWidget {
  const UpdateWrapper({super.key, required this.child});
  final Widget child;

  @override
  State<UpdateWrapper> createState() => _UpdateWrapperState();
}

class _UpdateWrapperState extends State<UpdateWrapper> {
  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid && !kDebugMode) {
      Future<void>.delayed(const Duration(milliseconds: 500), _checkInApp);
    }
  }

  Future<void> _checkInApp() async {
    try {
      final info = await InAppUpdate.checkForUpdate();
      if (!info.immediateUpdateAllowed) return;
      final result = await InAppUpdate.performImmediateUpdate();
      if (result == AppUpdateResult.inAppUpdateFailed) {
        ToastMessageUtils.error('Update Failed');
      } else if (result == AppUpdateResult.success) {
        ToastMessageUtils.success('Update Success');
      }
    } catch (e, s) {
      Log.e(e, s);
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class IosUpdateWrapper extends StatelessWidget {
  const IosUpdateWrapper({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Platform.isIOS
      ? UpgradeAlert(
          dialogStyle: UpgradeDialogStyle.cupertino,
          upgrader: Upgrader(),
          navigatorKey: AppNavigator.navigationKey,
          onUpdate: () => true,
          child: child,
        )
      : child;
}
