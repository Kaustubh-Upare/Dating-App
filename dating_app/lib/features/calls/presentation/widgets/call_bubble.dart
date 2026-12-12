import 'package:dating_app/core/theme/app_colors.dart';
import 'package:dating_app/core/widgets/pressable_scale.dart';
import 'package:dating_app/features/calls/domain/call_profile.dart';
import 'package:dating_app/features/calls/presentation/widgets/call_profile_artwork.dart';
import 'package:material_ui/material_ui.dart';

/// A circular profile in the audio bubble canvas, with a quick call button.
class CallBubble extends StatelessWidget {
  const CallBubble({
    super.key,
    required this.profile,
    required this.diameter,
    required this.onOpen,
    required this.onCall,
  });

  final CallProfile profile;
  final double diameter;
  final VoidCallback onOpen;
  final VoidCallback onCall;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final featured = profile.isFeatured;
    final callSize = (diameter * 0.3).clamp(26.0, 40.0).toDouble();
    final onlineSize = (diameter * 0.13).clamp(9.0, 14.0).toDouble();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: diameter,
          height: diameter,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: PressableScale(
                  pressedScale: 0.92,
                  semanticLabel: "Open ${profile.name}'s profile",
                  onTap: onOpen,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: featured
                              ? colorScheme.primary.withValues(alpha: 0.32)
                              : Colors.black.withValues(alpha: 0.35),
                          blurRadius: featured ? 26 : 14,
                          spreadRadius: featured ? 2 : 0,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: CallProfileArtwork(profile: profile),
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(
                          alpha: featured ? 0.38 : 0.16,
                        ),
                        width: featured ? 2 : 1.5,
                      ),
                    ),
                  ),
                ),
              ),
              if (profile.isOnline)
                Positioned(
                  top: diameter * 0.05,
                  right: diameter * 0.05,
                  child: Container(
                    width: onlineSize,
                    height: onlineSize,
                    decoration: BoxDecoration(
                      color: AppColors.online,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: colorScheme.surface,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              Positioned(
                right: -2,
                bottom: -2,
                child: PressableScale(
                  pressedScale: 0.86,
                  semanticLabel: 'Call ${profile.name}',
                  onTap: onCall,
                  child: Container(
                    width: callSize,
                    height: callSize,
                    decoration: BoxDecoration(
                      color: AppColors.online,
                      shape: BoxShape.circle,
                      border: Border.all(color: colorScheme.surface, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.online.withValues(alpha: 0.45),
                          blurRadius: 12,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.call,
                      size: callSize * 0.5,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          profile.firstName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 1),
        Text(
          profile.languages.join(' · '),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: theme.textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            height: 1.25,
          ),
        ),
      ],
    );
  }
}
