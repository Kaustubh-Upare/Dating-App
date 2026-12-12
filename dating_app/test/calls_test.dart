import 'package:dating_app/features/calls/data/sample_call_profiles.dart';
import 'package:dating_app/features/calls/presentation/widgets/call_bubble.dart';
import 'package:dating_app/features/calls/presentation/widgets/call_profile_artwork.dart';
import 'package:dating_app/features/calls/presentation/widgets/call_profile_card.dart';
import 'package:dating_app/features/calls/presentation/widgets/floating_avatar_wall.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support/pump_app.dart';

Future<void> openCallsTab(WidgetTester tester) async {
  await tester.tap(
    find.descendant(
      of: find.byType(NavigationBar),
      matching: find.byIcon(Icons.call_outlined),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> switchToAudio(WidgetTester tester) async {
  await tester.tap(find.text('Audio'));
  await tester.pumpAndSettle();
}

/// Sizes the test surface like a phone so the responsive layouts are exercised
/// at a realistic width.
void usePhoneSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(1179, 2556);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('calls tab opens on the video grid', (tester) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openCallsTab(tester);

    expect(find.byType(CallProfileCard), findsWidgets);
    expect(find.text('Online now'), findsOneWidget);
    expect(find.text('Sample data'), findsOneWidget);
    expect(find.text('Video'), findsOneWidget);
    expect(find.text('Audio'), findsOneWidget);
  });

  testWidgets('video grid fits three profiles per row on a phone', (
    tester,
  ) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openCallsTab(tester);

    final cards = find.byType(CallProfileCard);
    expect(cards, findsAtLeastNWidgets(4));

    final first = tester.getTopLeft(cards.at(0));
    final second = tester.getTopLeft(cards.at(1));
    final third = tester.getTopLeft(cards.at(2));
    final fourth = tester.getTopLeft(cards.at(3));

    expect(second.dy, moreOrLessEquals(first.dy));
    expect(third.dy, moreOrLessEquals(first.dy));
    expect(second.dx, greaterThan(first.dx));
    expect(third.dx, greaterThan(second.dx));

    // The fourth tile wraps onto the next row.
    expect(fourth.dy, greaterThan(first.dy));
    expect(fourth.dx, moreOrLessEquals(first.dx));
  });

  testWidgets('video grid adds columns on a wide screen', (tester) async {
    tester.view.physicalSize = const Size(800, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpSignedInApp(tester);
    await openCallsTab(tester);

    final cards = find.byType(CallProfileCard);
    expect(cards, findsAtLeastNWidgets(4));

    final firstRow = tester.getTopLeft(cards.at(0)).dy;
    for (var index = 1; index < 4; index++) {
      expect(tester.getTopLeft(cards.at(index)).dy, moreOrLessEquals(firstRow));
    }
  });

  testWidgets('switching to audio shows the bubble canvas', (tester) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openCallsTab(tester);
    await switchToAudio(tester);

    expect(find.byType(CallProfileCard), findsNothing);
    expect(find.byType(CallBubble), findsWidgets);

    for (final filter in ['Top', 'Online', 'New', 'Near you']) {
      expect(find.text(filter), findsOneWidget);
    }
  });

  testWidgets('filters change which bubbles are shown', (tester) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openCallsTab(tester);
    await switchToAudio(tester);

    final featured = sampleCallProfiles.where((p) => p.isFeatured).length;
    final online = sampleCallProfiles.where((p) => p.isOnline).length;

    expect(find.byType(CallBubble), findsNWidgets(featured));

    await tester.tap(find.text('Online'));
    await tester.pumpAndSettle();

    expect(find.byType(CallBubble), findsNWidgets(online));
  });

  testWidgets('audio wall scrolls horizontally', (tester) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openCallsTab(tester);
    await switchToAudio(tester);

    await tester.tap(find.text('Near you'));
    await tester.pumpAndSettle();

    final firstBubble = find.byType(CallBubble).first;
    final before = tester.getTopLeft(firstBubble).dx;

    await tester.drag(
      find.byKey(FloatingAvatarWall.scrollKey),
      const Offset(-200, 0),
    );
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(firstBubble).dx, lessThan(before));
  });

  testWidgets('audio wall advances on its own', (tester) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openCallsTab(tester);
    await switchToAudio(tester);

    final firstBubble = find.byType(CallBubble).first;
    final before = tester.getTopLeft(firstBubble).dx;

    // Past the auto-advance interval, then let the glide finish.
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(firstBubble).dx, lessThan(before));
  });

  testWidgets('tapping a bubble opens the audio profile', (tester) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openCallsTab(tester);
    await switchToAudio(tester);

    final bubble = find.byType(CallBubble).first;
    await tester.tap(
      find
          .descendant(of: bubble, matching: find.byType(CallProfileArtwork))
          .first,
    );
    await tester.pumpAndSettle();

    expect(find.text(sampleCallProfiles.first.bio), findsOneWidget);
    expect(find.text('Audio call'), findsOneWidget);
    expect(
      find.text('₹${sampleCallProfiles.first.ratePerMinute}'),
      findsOneWidget,
    );
  });

  testWidgets('tapping a video tile opens the video profile', (tester) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openCallsTab(tester);

    await tester.tap(find.byType(CallProfileCard).first);
    await tester.pumpAndSettle();

    expect(find.text(sampleCallProfiles.first.bio), findsOneWidget);
    expect(find.text('Video call'), findsOneWidget);
  });

  testWidgets('call button reports that calling is not live yet', (
    tester,
  ) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openCallsTab(tester);

    await tester.tap(find.byType(CallProfileCard).first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Video call'));
    await tester.pump();

    expect(find.textContaining('arrives in a later phase'), findsOneWidget);
  });

  testWidgets('back returns to the calls screen', (tester) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openCallsTab(tester);

    await tester.tap(find.byType(CallProfileCard).first);
    await tester.pumpAndSettle();
    expect(find.text('About'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    expect(find.text('About'), findsNothing);
    expect(find.byType(CallProfileCard), findsWidgets);
  });
}
