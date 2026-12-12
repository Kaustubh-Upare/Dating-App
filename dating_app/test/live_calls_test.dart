import 'package:dating_app/features/live_calls/data/sample_call_profiles.dart';
import 'package:dating_app/features/live_calls/presentation/widgets/call_profile_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support/pump_app.dart';

Future<void> openLiveTab(WidgetTester tester) async {
  await tester.tap(
    find.descendant(
      of: find.byType(NavigationBar),
      matching: find.byIcon(Icons.videocam_outlined),
    ),
  );
  await tester.pumpAndSettle();
}

/// Sizes the test surface like a phone so the responsive grid is exercised at
/// a realistic width.
void usePhoneSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(1179, 2556);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('live tab shows a grid of call profiles', (tester) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openLiveTab(tester);

    expect(find.byType(CallProfileCard), findsWidgets);
    expect(find.text('Online now'), findsOneWidget);
    expect(find.text('Sample data'), findsOneWidget);
  });

  testWidgets('grid fits three profiles per row on a phone', (tester) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openLiveTab(tester);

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

  testWidgets('grid adds columns on a wide screen', (tester) async {
    tester.view.physicalSize = const Size(800, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpSignedInApp(tester);
    await openLiveTab(tester);

    final cards = find.byType(CallProfileCard);
    expect(cards, findsAtLeastNWidgets(4));

    final firstRow = tester.getTopLeft(cards.at(0)).dy;
    for (var index = 1; index < 4; index++) {
      expect(tester.getTopLeft(cards.at(index)).dy, moreOrLessEquals(firstRow));
    }
  });

  testWidgets('tapping a profile opens its details', (tester) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openLiveTab(tester);

    final profile = sampleCallProfiles.first;
    await tester.tap(find.byType(CallProfileCard).first);
    await tester.pumpAndSettle();

    expect(find.text(profile.bio), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('₹${profile.ratePerMinute}'), findsOneWidget);
    expect(find.text('Video call'), findsOneWidget);
  });

  testWidgets('call button reports that calling is not live yet', (
    tester,
  ) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openLiveTab(tester);

    await tester.tap(find.byType(CallProfileCard).first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Video call'));
    await tester.pump();

    expect(find.textContaining('arrives in a later phase'), findsOneWidget);
  });

  testWidgets('back returns to the grid', (tester) async {
    usePhoneSurface(tester);
    await pumpSignedInApp(tester);
    await openLiveTab(tester);

    await tester.tap(find.byType(CallProfileCard).first);
    await tester.pumpAndSettle();
    expect(find.text('About'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    expect(find.text('About'), findsNothing);
    expect(find.byType(CallProfileCard), findsWidgets);
  });
}
