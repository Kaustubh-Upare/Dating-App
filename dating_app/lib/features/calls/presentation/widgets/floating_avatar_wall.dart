import 'dart:async';

import 'package:dating_app/core/theme/app_spacing.dart';
import 'package:dating_app/core/widgets/scale_fade_in.dart';
import 'package:dating_app/features/calls/domain/call_profile.dart';
import 'package:dating_app/features/calls/presentation/widgets/call_bubble.dart';
import 'package:material_ui/material_ui.dart';

/// A horizontally scrolling wall of floating avatars that advances on its own.
///
/// Profiles are laid out in columns of [perColumn] bubbles, each column nudged
/// vertically so the rows never line up. Every bubble is placed with
/// [Positioned], so a slightly tall label can never trigger a flex overflow —
/// the worst case is a little overlap, not a red error screen.
///
/// The wall glides forward by about half a screen every
/// [autoScrollInterval], wraps back to the start at the end, and pauses while
/// the visitor is dragging so it never fights their finger.
class FloatingAvatarWall extends StatefulWidget {
  const FloatingAvatarWall({
    super.key,
    required this.profiles,
    required this.onOpen,
    required this.onCall,
    this.horizontalPadding = AppSpacing.md,
    this.perColumn = 2,
    this.columnGap = 26,
    this.autoScroll = true,
    this.autoScrollInterval = const Duration(milliseconds: 3200),
  });

  final List<CallProfile> profiles;
  final ValueChanged<CallProfile> onOpen;
  final ValueChanged<CallProfile> onCall;
  final double horizontalPadding;
  final int perColumn;
  final double columnGap;
  final bool autoScroll;
  final Duration autoScrollInterval;

  /// Lets tests drive the horizontal scroll.
  static const Key scrollKey = ValueKey('avatar-wall-scroll');

  @override
  State<FloatingAvatarWall> createState() => _FloatingAvatarWallState();
}

class _FloatingAvatarWallState extends State<FloatingAvatarWall> {
  static const double _labelHeight = 54;
  static const double _bubbleSpacing = 30;
  static const double _maxOffset = 34;
  static const int _advanceDurationMs = 720;
  static const int _rewindDurationMs = 1100;

  final ScrollController _controller = ScrollController();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _restartTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _restartTimer() {
    _timer?.cancel();
    if (!widget.autoScroll) {
      return;
    }
    _timer = Timer.periodic(widget.autoScrollInterval, (_) => _advance());
  }

  void _advance() {
    if (!mounted || !_controller.hasClients) {
      return;
    }
    final position = _controller.position;
    if (!position.hasContentDimensions) {
      return;
    }
    final max = position.maxScrollExtent;
    if (max <= 0) {
      return;
    }
    final step = position.viewportDimension * 0.52;
    final next = position.pixels + step;

    if (next < max - 1) {
      _controller.animateTo(
        next,
        duration: const Duration(milliseconds: _advanceDurationMs),
        curve: Curves.easeInOutCubic,
      );
      return;
    }

    if (position.pixels < max - 1) {
      // Finish the last partial step before wrapping.
      _controller.animateTo(
        max,
        duration: const Duration(milliseconds: _advanceDurationMs),
        curve: Curves.easeInOutCubic,
      );
      return;
    }

    _controller.animateTo(
      0,
      duration: const Duration(milliseconds: _rewindDurationMs),
      curve: Curves.easeInOutCubic,
    );
  }

  bool _onScrollNotification(ScrollNotification notification) {
    // Only user-driven scrolling pauses the timer; the wall's own animation
    // must not keep restarting it.
    if (notification is ScrollStartNotification) {
      if (notification.dragDetails != null) {
        _timer?.cancel();
      }
    } else if (notification is ScrollEndNotification) {
      if (notification.dragDetails != null) {
        _restartTimer();
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : 440.0;
        final width = constraints.maxWidth;
        final columnWidth = (width * 0.40).clamp(140.0, 190.0).toDouble();
        final cellHeight = (height - _maxOffset) / widget.perColumn;
        final maxDiameter = cellHeight - _labelHeight - _bubbleSpacing;
        final preferred = columnWidth * 0.66;
        final base = (preferred < maxDiameter ? preferred : maxDiameter)
            .clamp(48.0, 200.0)
            .toDouble();
        final columnCount = (widget.profiles.length / widget.perColumn).ceil();

        return NotificationListener<ScrollNotification>(
          onNotification: _onScrollNotification,
          child: SingleChildScrollView(
            key: FloatingAvatarWall.scrollKey,
            controller: _controller,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: widget.horizontalPadding),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var column = 0; column < columnCount; column++) ...[
                  if (column > 0) SizedBox(width: widget.columnGap),
                  SizedBox(
                    width: columnWidth,
                    height: height,
                    child: Stack(
                      children: [
                        for (var slot = 0; slot < widget.perColumn; slot++)
                          if (column * widget.perColumn + slot <
                              widget.profiles.length)
                            Positioned(
                              top: _offsetFor(column) + slot * cellHeight,
                              left: 0,
                              right: 0,
                              height: cellHeight,
                              child: Center(
                                child: _bubble(
                                  column * widget.perColumn + slot,
                                  base,
                                ),
                              ),
                            ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _bubble(int index, double base) {
    final profile = widget.profiles[index];
    final factor = profile.isFeatured ? 1.0 : (index.isEven ? 0.86 : 0.76);

    return ScaleFadeIn(
      delay: Duration(milliseconds: (index * 45).clamp(0, 320)),
      child: CallBubble(
        profile: profile,
        diameter: base * factor,
        onOpen: () => widget.onOpen(profile),
        onCall: () => widget.onCall(profile),
      ),
    );
  }

  double _offsetFor(int column) => switch (column % 3) {
    0 => 0,
    1 => _maxOffset,
    _ => _maxOffset / 2,
  };
}
