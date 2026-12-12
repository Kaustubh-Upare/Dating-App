import 'package:dating_app/core/mock/sample_ui.dart';
import 'package:dating_app/core/theme/app_radius.dart';
import 'package:dating_app/core/theme/app_spacing.dart';
import 'package:dating_app/core/widgets/fade_slide_in.dart';
import 'package:dating_app/features/live_calls/data/sample_call_profiles.dart';
import 'package:dating_app/features/live_calls/presentation/widgets/call_profile_card.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Browse people available for a paid one-on-one video call.
///
/// The grid adapts its column count to the available width instead of assuming
/// a fixed three-per-row, so tiles stay a comfortable size on small phones and
/// on tablets.
class LiveCallsScreen extends StatelessWidget {
  const LiveCallsScreen({super.key});

  /// Comfortable tile width. The column count follows from it.
  static const double _targetTileWidth = 124;
  static const int _minColumns = 2;
  static const int _maxColumns = 6;
  static const double _tileSpacing = 12;

  /// Height of the name/occupation block under each square portrait.
  static const double _infoBandHeight = 56;

  /// How many tiles fit in one row for the given content width.
  static int columnsForWidth(double availableWidth) {
    if (availableWidth <= 0) {
      return _minColumns;
    }
    return (availableWidth / _targetTileWidth)
        .round()
        .clamp(_minColumns, _maxColumns)
        .toInt();
  }

  @override
  Widget build(BuildContext context) {
    final onlineCount = sampleCallProfiles.where((p) => p.isOnline).length;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final padding = constraints.maxWidth >= 600
                ? AppSpacing.lg
                : AppSpacing.md;
            final available = constraints.maxWidth - padding * 2;
            final columns = columnsForWidth(available);

            // Give every tile a square portrait plus the info band, so the
            // photo stays square at any column count instead of stretching.
            final tileWidth =
                (available - _tileSpacing * (columns - 1)) / columns;
            final tileAspect = tileWidth <= 0
                ? 1.0
                : tileWidth / (tileWidth + _infoBandHeight);

            return CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    padding,
                    AppSpacing.md,
                    padding,
                    0,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: FadeSlideIn(
                      child: _Header(onlineCount: onlineCount),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    padding,
                    AppSpacing.lg,
                    padding,
                    AppSpacing.lg,
                  ),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      mainAxisSpacing: _tileSpacing,
                      crossAxisSpacing: _tileSpacing,
                      childAspectRatio: tileAspect,
                    ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final profile = sampleCallProfiles[index];
                      final delayMs = (index * 28).clamp(0, 280).toInt();
                      return FadeSlideIn(
                        delay: Duration(milliseconds: delayMs),
                        child: CallProfileCard(
                          profile: profile,
                          onTap: () => context.push('/live/${profile.id}'),
                        ),
                      );
                    }, childCount: sampleCallProfiles.length),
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
  const _Header({required this.onlineCount});

  final int onlineCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Expanded(child: _LiveLabel()),
            SampleDataBadge(),
          ],
        ),
        const SizedBox(height: 10),
        Text.rich(
          TextSpan(
            children: [
              const TextSpan(text: 'Talk to someone\n'),
              TextSpan(
                text: 'right now',
                style: TextStyle(color: colorScheme.primary),
              ),
            ],
          ),
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Private one-on-one video calls, billed by the minute.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Text('Online now', style: theme.textTheme.titleMedium),
            const SizedBox(width: AppSpacing.sm),
            _CountBadge(count: onlineCount),
            const Spacer(),
            Text(
              '${sampleCallProfiles.length} people',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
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
