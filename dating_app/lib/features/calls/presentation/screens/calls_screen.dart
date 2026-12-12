import 'package:dating_app/core/animation/app_motion.dart';
import 'package:dating_app/core/mock/sample_ui.dart';
import 'package:dating_app/core/theme/app_radius.dart';
import 'package:dating_app/core/theme/app_spacing.dart';
import 'package:dating_app/core/widgets/fade_slide_in.dart';
import 'package:dating_app/core/widgets/pressable_scale.dart';
import 'package:dating_app/features/calls/data/sample_call_profiles.dart';
import 'package:dating_app/features/calls/domain/call_mode.dart';
import 'package:dating_app/features/calls/presentation/views/audio_calls_view.dart';
import 'package:dating_app/features/calls/presentation/views/video_calls_view.dart';
import 'package:dating_app/features/calls/presentation/widgets/calls_mode_toggle.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Paid one-on-one calls, with a Video / Audio switch.
///
/// Both modes show the same people and the same per-minute price; only the way
/// they are browsed differs.
class CallsScreen extends StatefulWidget {
  const CallsScreen({super.key});

  @override
  State<CallsScreen> createState() => _CallsScreenState();
}

class _CallsScreenState extends State<CallsScreen> {
  CallMode _mode = CallMode.video;

  void _selectMode(CallMode mode) {
    if (mode == _mode) {
      return;
    }
    HapticFeedback.selectionClick();
    setState(() => _mode = mode);
  }

  @override
  Widget build(BuildContext context) {
    final onlineCount = sampleCallProfiles.where((p) => p.isOnline).length;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final padding = constraints.maxWidth >= 600
                ? AppSpacing.lg
                : AppSpacing.md;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    padding,
                    AppSpacing.md,
                    padding,
                    0,
                  ),
                  child: FadeSlideIn(child: _Header()),
                ),
                const SizedBox(height: AppSpacing.md),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: padding),
                  child: CallsModeToggle(mode: _mode, onChanged: _selectMode),
                ),
                const SizedBox(height: AppSpacing.md),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: padding),
                  child: _CountRow(onlineCount: onlineCount),
                ),
                const SizedBox(height: AppSpacing.md),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: reduceMotion ? Duration.zero : AppMotion.medium,
                    switchInCurve: AppMotion.enter,
                    switchOutCurve: Curves.easeIn,
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.02),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: _mode == CallMode.video
                        ? const VideoCallsView(key: ValueKey('video'))
                        : const AudioCallsView(key: ValueKey('audio')),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Wrap rather than Row so the badge and balance drop to a second line
        // on narrow screens or with large text instead of overflowing.
        const Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            _LiveLabel(),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [SampleDataBadge(), _WalletChip()],
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          'Talk to someone new',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          'Private audio and video calls, billed by the minute.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _LiveLabel extends StatelessWidget {
  const _LiveLabel();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.primary.withValues(alpha: 0.55),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Text(
          'LIVE NOW',
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.4,
          ),
        ),
      ],
    );
  }
}

/// Placeholder balance. Real top-ups arrive with the payments phase.
class _WalletChip extends StatelessWidget {
  const _WalletChip();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return PressableScale(
      pressedScale: 0.94,
      semanticLabel: 'Add call balance',
      onTap: () => showSampleNotice(context, 'Call balance top-ups'),
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 5, 5, 5),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.account_balance_wallet_outlined,
              size: 14,
              color: colorScheme.primary,
            ),
            const SizedBox(width: 6),
            Text(
              '₹200',
              style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: colorScheme.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.add, size: 14, color: colorScheme.onPrimary),
            ),
          ],
        ),
      ),
    );
  }
}

class _CountRow extends StatelessWidget {
  const _CountRow({required this.onlineCount});

  final int onlineCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Text(
          'Online now',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        _CountBadge(count: onlineCount),
        const Spacer(),
        Text(
          '${sampleCallProfiles.length} people',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: Text(
          '$count',
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
