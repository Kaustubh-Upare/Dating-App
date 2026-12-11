import 'package:dating_app/core/animation/app_motion.dart';
import 'package:dating_app/core/theme/app_radius.dart';
import 'package:dating_app/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class AppCard extends StatefulWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(AppSpacing.md),
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      side: BorderSide(color: theme.colorScheme.outlineVariant),
    );
    final isInteractive = widget.onTap != null;

    return AnimatedScale(
      scale: _pressed ? 0.98 : 1,
      duration: AppMotion.fast,
      curve: AppMotion.enter,
      child: Material(
        color: theme.colorScheme.surfaceContainerLow,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onTap,
          onHighlightChanged: isInteractive
              ? (value) => setState(() => _pressed = value)
              : null,
          child: Padding(padding: widget.padding, child: widget.child),
        ),
      ),
    );
  }
}
