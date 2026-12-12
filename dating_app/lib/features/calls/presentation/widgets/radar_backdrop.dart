import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// A still radar sweep behind the floating avatars: concentric rings, a
/// crosshair, a soft centre glow and a few blips.
///
/// Deliberately static — a continuously rotating sweep would run forever and
/// make the screen impossible to settle in tests, and it competes with the
/// avatars for attention.
class RadarBackdrop extends StatelessWidget {
  const RadarBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return IgnorePointer(
      child: ClipRect(
        child: CustomPaint(
          painter: _RadarPainter(
            grid: Colors.white.withValues(alpha: 0.06),
            blip: colorScheme.primary,
          ),
        ),
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  const _RadarPainter({required this.grid, required this.blip});

  final Color grid;
  final Color blip;

  /// Fixed polar positions so the blips never move between rebuilds.
  static const _spots = <(double, double)>[
    (0.30, 0.42),
    (0.58, 1.86),
    (0.74, 3.24),
    (0.40, 4.35),
    (0.88, 5.42),
    (0.19, 2.62),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) {
      return;
    }

    final center = Offset(size.width / 2, size.height * 0.44);
    final maxRadius = math.max(size.width, size.height) * 0.46;

    canvas.drawCircle(
      center,
      maxRadius,
      Paint()
        ..shader = RadialGradient(
          colors: [
            blip.withValues(alpha: 0.13),
            blip.withValues(alpha: 0.05),
            Colors.transparent,
          ],
          stops: const [0, 0.55, 1],
        ).createShader(Rect.fromCircle(center: center, radius: maxRadius)),
    );

    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = grid;

    for (var ring = 1; ring <= 4; ring++) {
      canvas.drawCircle(center, maxRadius * ring / 4, line);
    }

    canvas.drawLine(
      Offset(center.dx - maxRadius, center.dy),
      Offset(center.dx + maxRadius, center.dy),
      line,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - maxRadius),
      Offset(center.dx, center.dy + maxRadius),
      line,
    );

    final halo = Paint()..color = blip.withValues(alpha: 0.14);
    final core = Paint()..color = blip.withValues(alpha: 0.55);

    for (final (radius, angle) in _spots) {
      final spot =
          center +
          Offset(math.cos(angle), math.sin(angle)) * (maxRadius * radius);
      canvas.drawCircle(spot, 7, halo);
      canvas.drawCircle(spot, 2.2, core);
    }
  }

  @override
  bool shouldRepaint(_RadarPainter oldDelegate) =>
      oldDelegate.grid != grid || oldDelegate.blip != blip;
}
