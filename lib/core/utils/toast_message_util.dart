import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:sawari/core/theme/theme_colors.dart';

import '../theme/app_spacing.dart';

/// Kind of message; each has its own color, icon and title.
enum ToastType { success, error, warning, info }

/// The one way the app shows a short message: a banner that slides in at
/// the top of the screen, above every page and sheet.
///
/// Use [success] / [error] / [warning] / [info]; [show] adds an optional
/// action button. Tap, or swipe up, left or right, to dismiss.
///
/// The type's title ("Error", ...) isn't shown; it's only read out by
/// screen readers via the semantics label.
class ToastMessageUtils {
  ToastMessageUtils._();

  /// Wired into MaterialApp.router via `scaffoldMessengerKey` in main.dart.
  /// Only used as a fallback before the navigator's overlay exists.
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  static GlobalKey<NavigatorState>? _navigatorKey;
  static OverlayEntry? _entry;
  static GlobalKey<_ToastBannerState>? _bannerKey;

  /// Called by `AppNavigator.init`: banners go in the root navigator's
  /// overlay, so they stay visible across navigation.
  static void attach(GlobalKey<NavigatorState> navigatorKey) {
    _navigatorKey = navigatorKey;
  }

  static void success(String message) => _show(message, ToastType.success);

  static void error(String message) => _show(message, ToastType.error);

  static void warning(String message) => _show(message, ToastType.warning);

  static void info(String message) => _show(message, ToastType.info);

  static void show(
    String message, {
    ToastType type = ToastType.info,
    Duration? duration,
    String? actionLabel,
    VoidCallback? onAction,
  }) => _show(
    message,
    type,
    duration: duration,
    actionLabel: actionLabel,
    onAction: onAction,
  );

  /// Slides the current banner away.
  static void dismiss() {
    final banner = _bannerKey?.currentState;
    if (banner != null) {
      banner.dismiss();
    } else {
      _removeNow();
    }
  }

  static Duration _durationFor(ToastType type, {required bool hasAction}) {
    if (hasAction) return const Duration(seconds: 5);
    return type == ToastType.error
        ? const Duration(seconds: 4)
        : const Duration(seconds: 3);
  }

  static void _show(
    String message,
    ToastType type, {
    Duration? duration,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final text = message.trim();
    if (text.isEmpty) return;

    // Inserting into the overlay mid-build would throw; wait for the frame.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _show(
          text,
          type,
          duration: duration,
          actionLabel: actionLabel,
          onAction: onAction,
        ),
      );
      return;
    }

    final hasAction = actionLabel != null && onAction != null;
    final shownFor = duration ?? _durationFor(type, hasAction: hasAction);
    final overlay = _navigatorKey?.currentState?.overlay;
    if (overlay == null) {
      _showFallback(text, shownFor);
      return;
    }

    _removeNow();
    final key = GlobalKey<_ToastBannerState>();
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _ToastBanner(
        key: key,
        message: text,
        type: type,
        duration: shownFor,
        actionLabel: hasAction ? actionLabel : null,
        onAction: hasAction ? onAction : null,
        onDismissed: () {
          if (entry.mounted) entry.remove();
          if (identical(_entry, entry)) {
            _entry = null;
            _bannerKey = null;
          }
        },
      ),
    );
    _entry = entry;
    _bannerKey = key;
    overlay.insert(entry);
  }

  static void _removeNow() {
    final entry = _entry;
    if (entry != null && entry.mounted) entry.remove();
    _entry = null;
    _bannerKey = null;
  }

  static void _showFallback(String text, Duration duration) {
    final messenger = messengerKey.currentState;
    if (messenger == null) return;
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(text), duration: duration));
  }
}

class _ToastStyle {
  const _ToastStyle(this.color, this.icon, this.title);

  final Color color;
  final IconData icon;
  final String title;

  static _ToastStyle of(ToastType type) => switch (type) {
    ToastType.success => const _ToastStyle(
      ThemeColors.green,
      Icons.check_rounded,
      'Success',
    ),
    ToastType.error => const _ToastStyle(
      ThemeColors.red,
      Icons.close_rounded,
      'Error',
    ),
    ToastType.warning => const _ToastStyle(
      ThemeColors.yellow,
      Icons.priority_high_rounded,
      'Warning',
    ),
    ToastType.info => const _ToastStyle(
      ThemeColors.primaryColor,
      Icons.info_outline_rounded,
      'Info',
    ),
  };
}

class _ToastBanner extends StatefulWidget {
  const _ToastBanner({
    super.key,
    required this.message,
    required this.type,
    required this.duration,
    required this.onDismissed,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final ToastType type;
  final Duration duration;
  final VoidCallback onDismissed;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  State<_ToastBanner> createState() => _ToastBannerState();
}

class _ToastBannerState extends State<_ToastBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
    reverseDuration: const Duration(milliseconds: 200),
  );
  late final Animation<Offset> _slide = Tween(
    begin: const Offset(0, -1.2),
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
  Timer? _timer;
  bool _dismissing = false;

  @override
  void initState() {
    super.initState();
    _controller.forward();
    _timer = Timer(widget.duration, dismiss);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  /// The card already slid off-screen; just drop the entry.
  void _removeAfterSwipe() {
    if (_dismissing) return;
    _dismissing = true;
    _timer?.cancel();
    widget.onDismissed();
  }

  Future<void> dismiss() async {
    if (_dismissing) return;
    _dismissing = true;
    _timer?.cancel();
    if (mounted) await _controller.reverse();
    widget.onDismissed();
  }

  @override
  Widget build(BuildContext context) {
    final style = _ToastStyle.of(widget.type);
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s12,
            AppSpacing.s8,
            AppSpacing.s12,
            0,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: SlideTransition(
                position: _slide,
                child: FadeTransition(
                  opacity: _controller,
                  child: GestureDetector(
                    onTap: dismiss,
                    onVerticalDragEnd: (d) {
                      if ((d.primaryVelocity ?? 0) < 0) dismiss();
                    },
                    child: Semantics(
                      liveRegion: true,
                      label: '${style.title}: ${widget.message}',
                      excludeSemantics: widget.actionLabel == null,
                      // Swipe left or right to dismiss (up works too).
                      child: Dismissible(
                        key: const ValueKey('toast'),
                        direction: DismissDirection.horizontal,
                        onDismissed: (_) => _removeAfterSwipe(),
                        child: _card(style),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _card(_ToastStyle style) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: ThemeColors.shadowColor.withValues(alpha: 0.14),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: ThemeColors.cardBackGroundColor,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.s12,
            AppSpacing.s12,
            widget.actionLabel == null ? AppSpacing.s16 : AppSpacing.s4,
            AppSpacing.s12,
          ),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: style.color,
                  shape: BoxShape.circle,
                ),
                child: Icon(style.icon, size: 18, color: ThemeColors.white),
              ),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: Text(
                  widget.message,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.35,
                    fontWeight: FontWeight.w500,
                    color: ThemeColors.black,
                  ),
                ),
              ),
              if (widget.actionLabel != null)
                TextButton(
                  onPressed: () {
                    widget.onAction?.call();
                    dismiss();
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: style.color,
                    visualDensity: VisualDensity.compact,
                  ),
                  child: Text(
                    widget.actionLabel!,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
