import 'package:dating_app/core/animation/app_motion.dart';
import 'package:dating_app/core/mock/sample_ui.dart';
import 'package:dating_app/core/theme/app_radius.dart';
import 'package:dating_app/core/theme/app_spacing.dart';
import 'package:dating_app/core/widgets/app_state_views.dart';
import 'package:dating_app/core/widgets/pressable_scale.dart';
import 'package:dating_app/features/calls/data/sample_call_profiles.dart';
import 'package:dating_app/features/calls/domain/call_profile.dart';
import 'package:dating_app/features/calls/presentation/widgets/floating_avatar_wall.dart';
import 'package:dating_app/features/calls/presentation/widgets/radar_backdrop.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

enum AudioFilter {
  top('Top'),
  online('Online'),
  fresh('New'),
  nearby('Near you');

  const AudioFilter(this.label);

  final String label;
}

/// Audio mode: filter tags above a horizontally scrolling wall of floating
/// avatars you can call by the minute.
class AudioCallsView extends StatefulWidget {
  const AudioCallsView({super.key});

  @override
  State<AudioCallsView> createState() => _AudioCallsViewState();
}

class _AudioCallsViewState extends State<AudioCallsView> {
  AudioFilter _filter = AudioFilter.top;

  List<CallProfile> get _profiles => switch (_filter) {
    AudioFilter.top =>
      sampleCallProfiles.where((profile) => profile.isFeatured).toList(),
    AudioFilter.online =>
      sampleCallProfiles.where((profile) => profile.isOnline).toList(),
    AudioFilter.fresh => sampleCallProfiles.reversed.toList(),
    AudioFilter.nearby => [
      ...sampleCallProfiles,
    ]..sort((a, b) => a.distanceKm.compareTo(b.distanceKm)),
  };

  void _selectFilter(AudioFilter filter) {
    if (filter == _filter) {
      return;
    }
    setState(() => _filter = filter);
  }

  @override
  Widget build(BuildContext context) {
    final profiles = _profiles;

    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = constraints.maxWidth >= 600
            ? AppSpacing.lg
            : AppSpacing.md;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: padding),
              child: Row(
                children: [
                  for (final filter in AudioFilter.values)
                    Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.sm),
                      child: _FilterChip(
                        label: filter.label,
                        selected: _filter == filter,
                        onTap: () => _selectFilter(filter),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const RadarBackdrop(),
                  AnimatedSwitcher(
                    duration: AppMotion.medium,
                    switchInCurve: AppMotion.enter,
                    switchOutCurve: Curves.easeIn,
                    child: profiles.isEmpty
                        ? const Center(
                            child: AppEmptyState(
                              icon: Icons.call_end_outlined,
                              title: 'Nobody here right now',
                              message:
                                  'Try another tag or check back in a bit.',
                            ),
                          )
                        : FloatingAvatarWall(
                            key: ValueKey(_filter),
                            profiles: profiles,
                            horizontalPadding: padding,
                            onOpen: (profile) =>
                                context.push('/calls/${profile.id}?mode=audio'),
                            onCall: (profile) =>
                                showSampleNotice(context, 'Audio calling'),
                          ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return PressableScale(
      pressedScale: 0.94,
      semanticLabel: '$label filter',
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppMotion.fast,
        curve: AppMotion.enter,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: selected
              ? colorScheme.primary
              : colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(
            color: selected ? colorScheme.primary : colorScheme.outlineVariant,
          ),
        ),
        child: Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: selected
                ? colorScheme.onPrimary
                : colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
