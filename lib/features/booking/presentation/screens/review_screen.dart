import 'package:sawari/core/utils/toast_message_util.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/booking/domain/booking_repository.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/booking/presentation/bloc/action_cubit.dart';

@RoutePage()
class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key, required this.bookingId});
  final String bookingId;

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final _comment = TextEditingController();
  int _vehicle = 0, _owner = 0;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Widget _stars(String label, int value, ValueChanged<int> onChanged) => Column(
    children: [
      Text(label),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 1; i <= 5; i++)
            IconButton(
              tooltip: '$i',
              icon: Icon(
                i <= value ? Icons.star : Icons.star_border,
                color: AppColors.marigold,
              ),
              onPressed: () => setState(() => onChanged(i)),
            ),
        ],
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return BlocProvider(
      create: (_) => ActionCubit(),
      child: BlocConsumer<ActionCubit, ActionState>(
        listener: (context, s) {
          if (s.result == null) return;
          ToastMessageUtils.success(t.reviewSent);
          context.router.maybePop();
        },
        builder: (context, s) => Scaffold(
          appBar: AppBar(
            actions: const [LanguageButton()],
            title: Text(t.rateTrip),
          ),
          body: ListView(
            padding: const EdgeInsets.all(AppMetrics.screenPadding),
            children: [
              _stars(t.vehicle, _vehicle, (v) => _vehicle = v),
              _stars(t.owner, _owner, (v) => _owner = v),
              TextField(
                controller: _comment,
                maxLines: 4,
                decoration: InputDecoration(labelText: t.feedback),
              ),
              if (s.failed) Text(t.errorUnknown),
              FilledButton(
                onPressed: _vehicle == 0 || _owner == 0 || s.busy
                    ? null
                    : () => context.read<ActionCubit>().run(() async {
                        await context.read<BookingRepository>().review(
                          widget.bookingId,
                          _vehicle,
                          _owner,
                          _comment.text,
                        );
                        return true;
                      }),
                child: Text(t.confirm),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
