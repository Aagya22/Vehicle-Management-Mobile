import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/core/utils/toast_message_util.dart';
import 'package:sawari/features/auth/domain/entities.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/profile/data/profile_repository.dart';
import 'package:sawari/features/vehicle/presentation/bloc/vehicle_cubits.dart';
import 'package:sawari/features/auth/presentation/bloc/logout_cubit.dart';

@RoutePage()
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _soon(BuildContext context) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.soon)));

  Future<void> _edit(BuildContext context, User user) async {
    final t = context.l10n;
    final repo = context.read<ProfileRepository>();
    final profile = context.read<LoadCubit<User>>();
    var name = user.fullName;
    final save = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(t.editProfile),
        content: TextFormField(initialValue: name, onChanged: (v) => name = v),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: Text(t.goBack),
          ),
          TextButton(
            onPressed: () => Navigator.pop(d, true),
            child: Text(t.save),
          ),
        ],
      ),
    );
    if (!(save ?? false) || name.trim().length < 2) return;
    try {
      await repo.updateName(name.trim());
      if (!profile.isClosed) await profile.load();
    } catch (_) {
      ToastMessageUtils.error(t.errorUnknown);
    }
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final cubit = context.read<LogoutCubit>();
    final yes = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(context.l10n.logOutAsk),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(context.l10n.goBack),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(context.l10n.logOut),
          ),
        ],
      ),
    );
    if (yes ?? false) await cubit.logout();
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (c) => LoadCubit<User>(() => c.read<ProfileRepository>().me()),
    child: BlocListener<LogoutCubit, LogoutStatus>(
      listener: (context, s) {
        if (s == LogoutStatus.done)
          context.router.root.replaceAll([const LoginRoute()]);
      },
      child: Scaffold(
        appBar: AppBar(title: Text(context.l10n.navProfile)),
        body: ListView(
          padding: const EdgeInsets.all(AppMetrics.screenPadding),
          children: [
            SegmentedButton<bool>(
              segments: [
                ButtonSegment(value: false, label: Text(context.l10n.customer)),
                ButtonSegment(value: true, label: Text(context.l10n.owner)),
              ],
              selected: const {false},
              onSelectionChanged: (_) => _soon(context),
            ),
            BlocBuilder<LoadCubit<User>, Load<User>>(
              builder: (context, s) => Card(
                child: ListTile(
                  title: Text(
                    s.data?.fullName ??
                        (s.failed ? context.l10n.loadFailed : 'Loading…'),
                  ),
                  subtitle: Text(s.data?.email ?? ''),
                  trailing: s.data == null
                      ? null
                      : IconButton(
                          tooltip: context.l10n.editProfile,
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () => _edit(context, s.data!),
                        ),
                  onTap: s.failed
                      ? () => context.read<LoadCubit<User>>().load()
                      : null,
                ),
              ),
            ),
            for (final label in [
              context.l10n.notifications,
              context.l10n.accountSettings,
              context.l10n.help,
            ])
              ListTile(
                title: Text(label),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.router.push(
                  label == context.l10n.notifications
                      ? const NotificationsRoute()
                      : const SettingsRoute(),
                ),
              ),
            OutlinedButton(
              onPressed: () => _confirmLogout(context),
              child: Text(context.l10n.logOut),
            ),
          ],
        ),
      ),
    ),
  );
}
