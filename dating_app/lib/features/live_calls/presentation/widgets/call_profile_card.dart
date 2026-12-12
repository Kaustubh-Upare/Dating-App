import 'package:dating_app/core/theme/app_colors.dart';
import 'package:dating_app/core/theme/app_radius.dart';
import 'package:dating_app/core/widgets/pressable_scale.dart';
import 'package:dating_app/features/live_calls/domain/call_profile.dart';
import 'package:dating_app/features/live_calls/presentation/widgets/call_profile_artwork.dart';
import 'package:material_ui/material_ui.dart';

/// A single tile in the Live grid: a square portrait with the price and online
/// state on the image, and the name, age and occupation underneath.
class CallProfileCard extends StatelessWidget {
  const CallProfileCard({
    super.key,
    required this.profile,
    required this.onTap,
  });

  final CallProfile profile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return PressableScale(
      pressedScale: 0.94,
      semanticLabel: "Open ${profile.name}'s profile",
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: ColoredBox(
          color: colorScheme.surfaceContainerLow,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Hero(
                          tag: 'call-profile-${profile.id}',
                          child: CallProfileArtwork(profile: profile),
                        ),
                        Positioned(
                          top: 8,
                          left: 8,
                          child: _RatePill(label: profile.rateLabel),
                        ),
                        if (profile.isOnline)
                          const Positioned(
                            top: 10,
                            right: 10,
                            child: _OnlineDot(),
                          ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                '${profile.name}, ${profile.age}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 3),
                            Icon(
                              Icons.verified,
                              size: 13,
                              color: colorScheme.primary,
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          profile.occupation,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // Border drawn last so the image cannot paint over it.
              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      border: Border.all(color: colorScheme.outlineVariant),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RatePill extends StatelessWidget {
  const _RatePill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.videocam_rounded, size: 11, color: Colors.white),
            const SizedBox(width: 3),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnlineDot extends StatelessWidget {
  const _OnlineDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 11,
      height: 11,
      decoration: BoxDecoration(
        color: AppColors.online,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.35),
          width: 1.5,
        ),
      ),
    );
  }
}
