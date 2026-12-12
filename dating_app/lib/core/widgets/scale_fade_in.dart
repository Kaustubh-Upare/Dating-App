import 'package:dating_app/core/animation/app_motion.dart';
import 'package:material_ui/material_ui.dart';

/// Fades and scales its child in on first build.
///
/// [delay] can stagger siblings. Respects the system "remove animations"
/// accessibility setting.
class ScaleFadeIn extends StatelessWidget {
  const ScaleFadeIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = AppMotion.medium,
    this.beginScale = 0.9,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final double beginScale;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return child;
    }

    final total = delay + duration;
    final start = total.inMicroseconds == 0
        ? 0.0
        : delay.inMicroseconds / total.inMicroseconds;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: total,
      curve: Interval(start, 1, curve: AppMotion.enter),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.scale(
            scale: beginScale + (1 - beginScale) * value,
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
