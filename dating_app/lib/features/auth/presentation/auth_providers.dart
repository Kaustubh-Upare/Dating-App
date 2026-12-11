import 'package:dating_app/features/auth/data/fake_auth_repository.dart';
import 'package:dating_app/features/auth/domain/auth_repository.dart';
import 'package:dating_app/features/auth/domain/auth_user.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// TEMPORARY: swap this override for the Supabase implementation in a later
/// phase. Nothing outside this file should depend on the fake directly.
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => FakeAuthRepository(),
);

final authControllerProvider = NotifierProvider<AuthController, AuthUser?>(
  AuthController.new,
);

class AuthController extends Notifier<AuthUser?> {
  @override
  AuthUser? build() => ref.read(authRepositoryProvider).currentUser;

  Future<void> signIn({required String email, required String password}) async {
    state = await ref
        .read(authRepositoryProvider)
        .signIn(email: email, password: password);
  }

  Future<void> signUp({required String email, required String password}) async {
    state = await ref
        .read(authRepositoryProvider)
        .signUp(email: email, password: password);
  }

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
    state = null;
  }
}
