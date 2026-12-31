import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/onboarding/data/onboarding_repository_impl.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/theme/app_colors.dart';

@RoutePage()
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pages = PageController();
  int _index = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await context.read<OnboardingRepository>().markSeen();
    if (mounted) await context.router.replaceAll([const LoginRoute()]);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final slides = [
      (Icons.directions_car_outlined, t.onboardTitle1, t.onboardText1),
      (Icons.receipt_long_outlined, t.onboardTitle2, t.onboardText2),
      (Icons.key_outlined, t.onboardTitle3, t.onboardText3),
    ];
    final last = _index == slides.length - 1;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppMetrics.authPadding),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextButton(onPressed: _finish, child: Text(t.skip)),
                    const LanguageButton(),
                  ],
                ),
              ),
              Expanded(
                child: PageView(
                  controller: _pages,
                  onPageChanged: (i) => setState(() => _index = i),
                  children: [
                    for (final (icon, title, text) in slides)
                      SingleChildScrollView(
                        child: Column(
                          children: [
                            const SizedBox(height: 40),
                            Icon(icon, size: 120, color: AppColors.pine),
                            const SizedBox(height: 40),
                            Text(
                              title,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 12),
                            Text(text, textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Semantics(
                label: '${_index + 1} / ${slides.length}',
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < slides.length; i++)
                      Container(
                        width: i == _index ? 24 : 8,
                        height: 8,
                        margin: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: i == _index
                              ? AppColors.pine
                              : AppColors.outlineVariant,
                          borderRadius: BorderRadius.circular(
                            AppMetrics.chipRadius,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: last
                    ? _finish
                    : () => _pages.nextPage(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOut,
                      ),
                child: Text(last ? t.getStarted : t.next),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
