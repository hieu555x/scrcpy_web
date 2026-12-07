import 'dart:async';
import 'package:flutter/material.dart';

import '../models/scrcpy_state.dart';
import '../theme/app_theme.dart';
import '../l10n/generated/app_localizations.dart';
import '../viewmodels/locale_controller.dart' show LocaleController;

// Re-export locale helpers so consumers can use them without importing
// the generated directory twice.
export '../l10n/generated/app_localizations.dart';
export '../viewmodels/locale_controller.dart'
    show LocaleController, supportedLocales, appLocalizationsDelegates;

/// Chấm tín hiệu — phần tử nhận diện lặp lại khắp giao diện:
/// tab thiết bị, chip trạng thái, dock điều khiển.
class SignalDot extends StatefulWidget {
  final Color color;
  final bool pulse;
  final double size;

  const SignalDot({
    super.key,
    required this.color,
    this.pulse = false,
    this.size = 8,
  });

  @override
  State<SignalDot> createState() => _SignalDotState();
}

class _SignalDotState extends State<SignalDot> with TickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduced = MediaQuery.disableAnimationsOf(context);
    if (widget.pulse && !reduced && _controller == null) {
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1200),
      )..repeat(reverse: true);
    } else if ((!widget.pulse || reduced) && _controller != null) {
      _controller?.dispose();
      _controller = null;
    }
  }

  @override
  void didUpdateWidget(covariant SignalDot old) {
    super.didUpdateWidget(old);
    final reduced = MediaQuery.disableAnimationsOf(context);
    final shouldPulse = widget.pulse && !reduced;
    if (shouldPulse && _controller == null) {
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1200),
      )..repeat(reverse: true);
    } else if (!shouldPulse && _controller != null) {
      _controller?.dispose();
      _controller = null;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final core = Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        color: widget.color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: widget.color.withAlpha(110),
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
    );

    final controller = _controller;
    if (controller == null) return core;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final t = controller.value;
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: widget.size + t * 8,
              height: widget.size + t * 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.color.withAlpha(((1 - t) * 90).round()),
              ),
            ),
            core,
          ],
        );
      },
    );
  }
}

/// Hiệu ứng vào trang: trượt nhẹ + hiện dần, lệch nhau theo [delay].
/// Bỏ qua hoàn toàn khi người dùng bật giảm chuyển động.
class FadeIn extends StatefulWidget {
  final Widget child;
  final Duration delay;

  const FadeIn({super.key, required this.child, this.delay = Duration.zero});

  @override
  State<FadeIn> createState() => _FadeInState();
}

class _FadeInState extends State<FadeIn> {
  bool _visible = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (MediaQuery.disableAnimationsOf(context)) {
        setState(() => _visible = true);
        return;
      }
      _timer = Timer(widget.delay, () {
        if (mounted) setState(() => _visible = true);
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _visible ? 1 : 0,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
      child: AnimatedSlide(
        offset: _visible ? Offset.zero : const Offset(0, 0.015),
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

/// Khối thương hiệu: ô vuông bo góc chứa chấm tín hiệu + wordmark.
/// Bo góc 10px — chuẩn utility UI.
class BrandMark extends StatelessWidget {
  final bool isDark;

  const BrandMark({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final t = AppLocalizations.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Logo box — accent màu, dot ngược màu
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: scheme.primary,
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: SignalDot(color: scheme.onPrimary, size: 10),
        ),
        const SizedBox(width: 10),
        Text(
          t!.appTitleShort,
          style: TextStyle(
            fontFamily: AppFonts.display,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.4,
            color: scheme.onSurface,
          ),
        ),
      ],
    );
  }
}

/// Nút chuyển ngôn ngữ EN / VI trên thanh trên.
class LocaleToggle extends StatelessWidget {
  final LocaleController localeController;

  const LocaleToggle({super.key, required this.localeController});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final icon = localeController.isVietnamese
        ? const Text(
            'VN',
            style: TextStyle(fontSize: 11, fontFamily: AppFonts.mono),
          )
        : const Text(
            'EN',
            style: TextStyle(fontSize: 11, fontFamily: AppFonts.mono),
          );
    return Tooltip(
      message: localeController.isVietnamese
          ? AppLocalizations.of(context)!.localeEnglish
          : AppLocalizations.of(context)!.localeVietnamese,
      child: IconButton(
        onPressed: localeController.toggleLocale,
        icon: icon,
        color: scheme.onSurfaceVariant,
        style: IconButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        ),
      ),
    );
  }
}

/// Nút hành động chính "Kết nối thiết bị" trên thanh trên.
class ConnectButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const ConnectButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final t = AppLocalizations.of(context);
    return FilledButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.usb, size: 17),
      label: Text(t!.connectDevice),
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        textStyle: const TextStyle(
          fontFamily: AppFonts.body,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

/// Trạng thái kết nối dạng chữ mono kèm chấm tín hiệu.
/// Dùng semantic color từ scheme thay vì hard-code.
class StatusChip extends StatelessWidget {
  final ScrcpyState state;
  final bool isDark;

  const StatusChip({super.key, required this.state, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final color = AppColors.signalColor(isDark, state.name);
    final bg = AppColors.signalBackground(isDark, state.name);
    final label = switch (state) {
      ScrcpyState.connected => t.statusConnected,
      ScrcpyState.connecting => t.statusConnecting,
      ScrcpyState.error => t.statusError,
      ScrcpyState.disconnected => t.statusDisconnected,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: bg,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SignalDot(color: color, pulse: state == ScrcpyState.connecting),
          const SizedBox(width: 7),
          Text(
            label,
            style: TextStyle(
              fontFamily: AppFonts.mono,
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.7,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
