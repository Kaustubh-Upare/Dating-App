import 'package:dating_app/app.dart';
import 'package:dating_app/features/auth/data/fake_auth_repository.dart';
import 'package:dating_app/features/auth/domain/auth_user.dart';
import 'package:dating_app/features/auth/presentation/auth_providers.dart';
import 'package:dating_app/features/onboarding/presentation/age_gate_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Skips the age gate without touching its real persistence.
class ConfirmedAgeGateController extends AgeGateController {
  @override
  bool build() => true;
}

/// Pumps the app past the age gate with a signed-in fake account.
Future<void> pumpSignedInApp(WidgetTester tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ageGateConfirmedProvider.overrideWith(ConfirmedAgeGateController.new),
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
