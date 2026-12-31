import 'package:sawari/core/utils/toast_message_util.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/core/utils/log.dart';
import 'package:sawari/features/profile/data/profile_repository.dart';
import 'package:sawari/features/auth/presentation/bloc/logout_cubit.dart';
import 'package:sawari/features/settings/presentation/bloc/locale_cubit.dart';

@RoutePage()
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _delete(BuildContext context) async {
    final t = context.l10n;
    final repo = context.read<ProfileRepository>();
    final logout = context.read<LogoutCubit>();
    final router = context.router.root;
    final yes = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(t.deleteAsk),
        content: Text(t.deleteNote),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: Text(t.goBack),
          ),
          TextButton(
            onPressed: () => Navigator.pop(d, true),
            child: Text(t.deleteAccount),
          ),
        ],
      ),
    );
    if (!(yes ?? false)) return;
    try {
      await repo.deleteAccount();
      await logout.logout();
      await router.replaceAll([const LoginRoute()]);
    } catch (e, s) {
      Log.e(e, s);
      ToastMessageUtils.error(t.errorUnknown);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final code = Localizations.localeOf(context).languageCode;
    return Scaffold(
      appBar: AppBar(
        actions: const [LanguageButton()],
        title: Text(t.accountSettings),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppMetrics.screenPadding),
        children: [
          Text(t.language),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'en', label: Text('English')),
              ButtonSegment(value: 'ne', label: Text('नेपाली')),
            ],
            selected: {code},
            onSelectionChanged: (s) =>
                context.read<LocaleCubit>().select(s.first),
          ),
          for (final (title, body) in [
            (t.help, t.supportText),
            (t.terms, t.legalText),
            (t.privacy, t.legalText),
          ])
            ExpansionTile(title: Text(title), children: [Text(body)]),
          TextButton(
            onPressed: () => _delete(context),
            child: Text(t.deleteAccount),
          ),
        ],
      ),
    );
  }
}
