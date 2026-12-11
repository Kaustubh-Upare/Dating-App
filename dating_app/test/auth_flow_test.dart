import 'package:dating_app/app.dart';
import 'package:dating_app/features/auth/data/fake_auth_repository.dart';
import 'package:dating_app/features/auth/presentation/auth_providers.dart';
import 'package:dating_app/features/onboarding/presentation/age_gate_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _ConfirmedAgeGateController extends AgeGateController {
  @override
  bool build() => true;
}

Future<void> pumpAuthApp(WidgetTester tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ageGateConfirmedProvider.overrideWith(_ConfirmedAgeGateController.new),
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(latency: Duration.zero),
        ),
      ],
      child: const DatingApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows the login screen when signed out', (tester) async {
    await pumpAuthApp(tester);

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('validates empty login fields', (tester) async {
    await pumpAuthApp(tester);

    await tester.tap(find.text('Sign in'));
    await tester.pump();

    expect(find.text('Enter your email.'), findsOneWidget);
    expect(find.text('Enter your password.'), findsOneWidget);
  });

  testWidgets('signs in with the demo account and opens the shell', (
    tester,
  ) async {
    await pumpAuthApp(tester);

    await tester.enterText(find.byType(TextFormField).at(0), 'demo@dating.app');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Ananya, 27'), findsOneWidget);
  });

  testWidgets('shows an error for wrong credentials', (tester) async {
    await pumpAuthApp(tester);

    await tester.enterText(find.byType(TextFormField).at(0), 'demo@dating.app');
    await tester.enterText(find.byType(TextFormField).at(1), 'wrong-password');
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Incorrect email or password.'), findsOneWidget);
    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('creates an account and opens the shell', (tester) async {
    await pumpAuthApp(tester);

    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'new@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');
    await tester.enterText(find.byType(TextFormField).at(2), 'password123');
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
