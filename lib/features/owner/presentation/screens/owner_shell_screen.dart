import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/shell/presentation/widget/app_bottom_nav.dart';

@RoutePage()
class OwnerShellScreen extends StatelessWidget {
  const OwnerShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AutoTabsRouter(
      routes: const [
        OwnerDashboardRoute(),
        MyVehiclesRoute(),
        OwnerRequestsRoute(),
        EarningsRoute(),
        ProfileRoute(),
      ],
      builder: (context, child) {
        final tabs = AutoTabsRouter.of(context);
        return Scaffold(
          body: child,
          bottomNavigationBar: AppBottomNav(
            index: tabs.activeIndex,
            onSelected: tabs.setActiveIndex,
            items: [
              (t.dashboard, Icons.dashboard_outlined),
              (t.myVehicles, Icons.directions_car_outlined),
              (t.navBookings, Icons.calendar_today_outlined),
              (t.earnings, Icons.bar_chart),
              (t.navProfile, Icons.person_outline),
            ],
          ),
        );
      },
    );
  }
}
