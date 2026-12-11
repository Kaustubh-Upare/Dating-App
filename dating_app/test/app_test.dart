import 'package:dating_app/app.dart';
import 'package:dating_app/features/auth/data/fake_auth_repository.dart';
import 'package:dating_app/features/auth/domain/auth_user.dart';
import 'package:dating_app/features/auth/presentation/auth_providers.dart';
import 'package:dating_app/features/onboarding/presentation/age_gate_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _ConfirmedAgeGateController extends AgeGateController {
  @override
  bool build() => true;
}

Future<void> pumpSignedInApp(WidgetTester tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ageGateConfirmedProvider.overrideWith(_ConfirmedAgeGateController.new),
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(
            latency: Duration.zero,
            initialUser: const AuthUser(
              id: 'test-user',
              email: 'test@example.com',
            ),
          ),
        ),
      ],
      child: const DatingApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('starts at the age gate when onboarding is not done', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: DatingApp()));
    await tester.pumpAndSettle();

    expect(find.text('Before we start'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('age gate asks for a date of birth before continuing', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: DatingApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue'));
    await tester.pump();

    expect(find.text('Select your date of birth.'), findsOneWidget);
  });

  testWidgets('renders the shell with sample discovery content', (
    tester,
  ) async {
    await pumpSignedInApp(tester);

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Discover'), findsWidgets);
    expect(find.text('Sample data'), findsOneWidget);
    expect(find.text('Ananya, 27'), findsOneWidget);
  });

  testWidgets('switches between tabs', (tester) async {
    await pumpSignedInApp(tester);

    Finder navIcon(IconData icon) => find.descendant(
      of: find.byType(NavigationBar),
      matching: find.byIcon(icon),
    );

    await tester.tap(navIcon(Icons.favorite_outline));
    await tester.pumpAndSettle();
    expect(find.text('Matched 2 days ago'), findsOneWidget);

    await tester.tap(navIcon(Icons.chat_bubble_outline));
    await tester.pumpAndSettle();
    expect(find.text('That sounds like a plan 😊'), findsOneWidget);
  });
}
