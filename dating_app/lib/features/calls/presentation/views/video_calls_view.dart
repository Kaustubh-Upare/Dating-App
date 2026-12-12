import 'package:dating_app/core/theme/app_spacing.dart';
import 'package:dating_app/core/widgets/fade_slide_in.dart';
import 'package:dating_app/features/calls/data/sample_call_profiles.dart';
import 'package:dating_app/features/calls/presentation/widgets/call_profile_card.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Video mode: a responsive grid of square profile tiles.
class VideoCallsView extends StatelessWidget {
  const VideoCallsView({super.key});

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
    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = constraints.maxWidth >= 600
            ? AppSpacing.lg
            : AppSpacing.md;
        final available = constraints.maxWidth - padding * 2;
        final columns = columnsForWidth(available);

        // Give every tile a square portrait plus the info band, so the photo
        // stays square at any column count instead of stretching.
        final tileWidth = (available - _tileSpacing * (columns - 1)) / columns;
        final tileAspect = tileWidth <= 0
            ? 1.0
            : tileWidth / (tileWidth + _infoBandHeight);

        return CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(padding, 0, padding, AppSpacing.lg),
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
                      onTap: () =>
                          context.push('/calls/${profile.id}?mode=video'),
                    ),
                  );
                }, childCount: sampleCallProfiles.length),
              ),
            ),
          ],
        );
      },
    );
  }
}
