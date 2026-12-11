import 'package:dating_app/app.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders the app shell on the Discover tab', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: DatingApp()));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Profiles to discover will appear here.'), findsOneWidget);
  });

  testWidgets('switches between tabs', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: DatingApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Matches'));
    await tester.pumpAndSettle();
    expect(find.text('Your matches will appear here.'), findsOneWidget);

    await tester.tap(find.text('Chats'));
    await tester.pumpAndSettle();
    expect(find.text('Your conversations will appear here.'), findsOneWidget);
  });
}
