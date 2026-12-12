import 'package:dating_app/core/animation/app_motion.dart';
import 'package:dating_app/core/theme/app_radius.dart';
import 'package:dating_app/core/theme/app_spacing.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

enum AppButtonVariant { primary, secondary, text }

class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.expand = true,
  });

  const AppButton.secondary({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.isLoading = false,
    this.expand = true,
  }) : variant = AppButtonVariant.secondary;

  const AppButton.text({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.isLoading = false,
    this.expand = true,
  }) : variant = AppButtonVariant.text;

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;
  final bool isLoading;
  final bool expand;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton>
    with SingleTickerProviderStateMixin {
  /// Values below zero let the release animation overshoot slightly, which
  /// gives the button a small spring-back instead of a dead stop.
  late final AnimationController _press = AnimationController(
    vsync: this,
    duration: AppMotion.fast,
    lowerBound: -0.12,
  );

  bool get _isInteractive => !widget.isLoading && widget.onPressed != null;

  bool get _reduceMotion => MediaQuery.disableAnimationsOf(context);

  @override
  void didUpdateWidget(covariant AppButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isInteractive && _press.value != 0) {
      _press.value = 0;
    }
  }

  @override
  void dispose() {
    _press.dispose();
    super.dispose();
  }

  void _pressIn() {
    if (!_isInteractive || _reduceMotion) {
      return;
    }
    _press.animateTo(
      1,
      duration: const Duration(milliseconds: 90),
      curve: Curves.easeOutCubic,
    );
  }

  void _pressOut() {
    if (!_isInteractive) {
      return;
    }
    if (_reduceMotion) {
      _press.value = 0;
      return;
    }
    _press.animateBack(
      0,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutBack,
    );
  }

  void _handlePressed() {
    if (!_isInteractive) {
      return;
    }
    if (widget.variant != AppButtonVariant.text) {
      HapticFeedback.selectionClick();
    }
    widget.onPressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final effectiveOnPressed = _isInteractive ? _handlePressed : null;
    final content = AnimatedSwitcher(
      duration: AppMotion.fast,
      switchInCurve: AppMotion.enter,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.92, end: 1).animate(animation),
            child: child,
          ),
        );
      },
      child: _ButtonContent(
        key: ValueKey(widget.isLoading),
        label: widget.label,
        icon: widget.icon,
        isLoading: widget.isLoading,
        variant: widget.variant,
      ),
    );

    final button = switch (widget.variant) {
      AppButtonVariant.primary => FilledButton(
        onPressed: effectiveOnPressed,
        child: content,
      ),
      AppButtonVariant.secondary => OutlinedButton(
        onPressed: effectiveOnPressed,
        child: content,
      ),
      AppButtonVariant.text => TextButton(
        onPressed: effectiveOnPressed,
        child: content,
      ),
    };

    final sized = widget.expand
        ? SizedBox(width: double.infinity, child: button)
        : button;

    return Listener(
      onPointerDown: (_) => _pressIn(),
      onPointerUp: (_) => _pressOut(),
      onPointerCancel: (_) => _pressOut(),
      child: AnimatedBuilder(
        animation: _press,
        builder: (context, child) {
          final press = _press.value.clamp(0.0, 1.0);
          final scale = 1 - 0.045 * _press.value;

          return Transform.scale(
            scale: scale,
            child: widget.variant == AppButtonVariant.primary
                ? DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.primary.withValues(
                            alpha: 0.30 - 0.16 * press,
                          ),
                          blurRadius: 18 - 10 * press,
                          offset: Offset(0, 7 - 5 * press),
                        ),
                      ],
                    ),
                    child: child,
                  )
                : child,
          );
        },
        child: sized,
      ),
    );
  }
}

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    super.key,
    required this.label,
    required this.icon,
    required this.isLoading,
    required this.variant,
  });

  final String label;
  final IconData? icon;
  final bool isLoading;
  final AppButtonVariant variant;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final foreground = variant == AppButtonVariant.primary
        ? colorScheme.onPrimary
        : colorScheme.primary;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isLoading)
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2, color: foreground),
          )
        else if (icon != null)
          Icon(icon, size: 20),
        if (isLoading || icon != null) const SizedBox(width: AppSpacing.sm),
        // Flexible so a long label (or a large text scale) ellipsizes instead
        // of overflowing a narrow button.
        Flexible(
          child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}
