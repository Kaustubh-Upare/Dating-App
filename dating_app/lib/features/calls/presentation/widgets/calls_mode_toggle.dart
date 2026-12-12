import 'package:dating_app/core/animation/app_motion.dart';
import 'package:dating_app/core/theme/app_radius.dart';
import 'package:dating_app/features/calls/domain/call_mode.dart';
import 'package:material_ui/material_ui.dart';

/// Segmented Video / Audio switch with a sliding pill indicator.
class CallsModeToggle extends StatelessWidget {
  const CallsModeToggle({
    super.key,
    required this.mode,
    required this.onChanged,
  });

  final CallMode mode;
  final ValueChanged<CallMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: SizedBox(
        height: 44,
        child: Stack(
          children: [
            Positioned.fill(
              child: AnimatedAlign(
                alignment: mode == CallMode.video
                    ? Alignment.centerLeft
                    : Alignment.centerRight,
                duration: reduceMotion ? Duration.zero : AppMotion.medium,
                curve: AppMotion.emphasized,
                child: FractionallySizedBox(
                  widthFactor: 0.5,
                  heightFactor: 1,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.primary.withValues(alpha: 0.32),
                          blurRadius: 14,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Row(
                children: [
                  Expanded(
                    child: _Segment(
                      icon: Icons.videocam_rounded,
                      label: CallMode.video.label,
                      selected: mode == CallMode.video,
                      onTap: () => onChanged(CallMode.video),
                    ),
                  ),
                  Expanded(
                    child: _Segment(
                      icon: Icons.call_rounded,
                      label: CallMode.audio.label,
                      selected: mode == CallMode.audio,
                      onTap: () => onChanged(CallMode.audio),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = selected
        ? theme.colorScheme.onPrimary
        : theme.colorScheme.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: selected,
      label: '$label calls',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: TweenAnimationBuilder<Color?>(
            tween: ColorTween(end: color),
            duration: AppMotion.fast,
            builder: (context, animatedColor, _) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 18, color: animatedColor),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: animatedColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
