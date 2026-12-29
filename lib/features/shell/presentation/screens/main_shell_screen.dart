import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/features/shell/presentation/widget/app_bottom_nav.dart';

@RoutePage()
class MainShellScreen extends StatelessWidget {
  const MainShellScreen({super.key});

  @override
  Widget build(BuildContext context) => AutoTabsRouter(
        routes: [HomeRoute(), SearchRoute(), BookingsRoute(), FavoritesRoute(), ProfileRoute()],
        builder: (context, child) {
          final tabs = AutoTabsRouter.of(context);
          return Scaffold(
            body: child,
            bottomNavigationBar:
                AppBottomNav(index: tabs.activeIndex, onSelected: tabs.setActiveIndex),
          );
        },
      );
}
