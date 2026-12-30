import 'package:flutter/material.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.index,
    required this.onSelected,
    this.items,
  });
  final List<(String, IconData)>? items;
  final int index;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final items =
        this.items ??
        [
          (context.l10n.navHome, Icons.home_outlined),
          (context.l10n.navExplore, Icons.search),
          (context.l10n.navBookings, Icons.calendar_today_outlined),
          (context.l10n.navFavorites, Icons.favorite_border),
          (context.l10n.navProfile, Icons.person_outline),
        ];
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: AppColors.white,
          indicatorColor: AppColors.transparent,
          iconTheme: WidgetStateProperty.resolveWith(
            (s) => IconThemeData(
              color: s.contains(WidgetState.selected)
                  ? AppColors.pine
                  : AppColors.slate,
            ),
          ),
          labelTextStyle: WidgetStateProperty.resolveWith((s) {
            final on = s.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 11,
              fontWeight: on ? FontWeight.w800 : FontWeight.w400,
              color: on ? AppColors.pine : AppColors.slate,
            );
          }),
        ),
        child: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: onSelected,
          destinations: [
            for (final (label, icon) in items)
              NavigationDestination(icon: Icon(icon), label: label),
          ],
        ),
      ),
    );
  }
}
