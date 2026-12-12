import 'package:dating_app/features/calls/domain/call_profile.dart';
import 'package:material_ui/material_ui.dart';

/// Placeholder artwork for call profiles until real photos arrive.
///
/// Each profile gets a stable gradient derived from its id, so the same person
/// keeps the same look in the grid, in the bubbles, and on the detail screen.
/// The oversized initial scales with the available width, which keeps it
/// proportionate from a small bubble up to a full-bleed hero.
class CallProfileArtwork extends StatelessWidget {
  const CallProfileArtwork({super.key, required this.profile});

  final CallProfile profile;

  static const _gradients = <List<Color>>[
    [Color(0xFF5C1038), Color(0xFF1A0E2E)],
    [Color(0xFF3C1258), Color(0xFF120A24)],
    [Color(0xFF123A46), Color(0xFF07161C)],
    [Color(0xFF4E1A12), Color(0xFF1B0E09)],
    [Color(0xFF2A1450), Color(0xFF100A1E)],
    [Color(0xFF4A2410), Color(0xFF1A0F08)],
  ];

  @override
  Widget build(BuildContext context) {
    final colors = _gradients[_seed % _gradients.length];
    final initial = profile.firstName.isEmpty
        ? '?'
        : profile.firstName[0].toUpperCase();

    return LayoutBuilder(
      builder: (context, constraints) {
        final initialSize = (constraints.maxWidth * 0.46)
            .clamp(40.0, 200.0)
            .toDouble();

        return Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: colors,
                ),
              ),
            ),
            // Soft highlight so the tile reads as a portrait rather than a
            // flat colour block.
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0.45, -0.6),
                  radius: 0.9,
                  colors: [
                    Colors.white.withValues(alpha: 0.10),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            Align(
              alignment: const Alignment(0, -0.18),
              child: Text(
                initial,
                style: TextStyle(
                  fontSize: initialSize,
                  height: 1,
                  fontWeight: FontWeight.w800,
                  color: Colors.white.withValues(alpha: 0.14),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  int get _seed {
    var value = 0;
    for (final unit in profile.id.codeUnits) {
      value = (value + unit) % 9973;
    }
    return value;
  }
}
