import 'package:sawari/core/utils/toast_message_util.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:sawari/features/booking/domain/booking_repository.dart';
import 'package:sawari/features/settings/presentation/widget/language_button.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/navigation/app_router.dart';
import 'package:sawari/core/theme/app_colors.dart';
import 'package:sawari/features/vehicle/domain/vehicle.dart';
import 'package:sawari/features/booking/presentation/bloc/action_cubit.dart';

@RoutePage()
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key, required this.booking});
  final Booking booking;

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _method = 'eSewa';

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final b = widget.booking;
    return BlocProvider(
      create: (_) => ActionCubit(),
      child: BlocConsumer<ActionCubit, ActionState>(
        listener: (context, s) {
          if (s.result == null) return;
          ToastMessageUtils.success(t.paymentDone);
          context.router.root.replaceAll([
            MainShellRoute(children: [BookingsRoute()]),
          ]);
        },
        builder: (context, s) => Scaffold(
          appBar: AppBar(
            actions: const [LanguageButton()],
            title: Text(t.payment),
          ),
          body: ListView(
            padding: const EdgeInsets.all(AppMetrics.screenPadding),
            children: [
              ListTile(
                title: Text(b.vehicleName),
                trailing: Text(npr(b.total)),
              ),
              for (final m in ['eSewa', 'Khalti', 'ConnectIPS'])
                ListTile(
                  title: Text(m),
                  leading: Icon(
                    m == _method
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                  ),
                  selected: m == _method,
                  onTap: () => setState(() => _method = m),
                ),
              if (s.failed) Text(t.paymentFailed),
              FilledButton(
                onPressed: s.busy
                    ? null
                    : () => context.read<ActionCubit>().run(() async {
                        await context.read<BookingRepository>().pay(
                          b.id,
                          _method,
                        );
                        return true;
                      }),
                child: Text(t.payNow),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
