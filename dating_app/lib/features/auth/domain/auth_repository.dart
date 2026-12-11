import 'package:dating_app/features/auth/domain/auth_user.dart';

/// Contract for authentication. The Phase 2 implementation is an in-memory
/// fake; a Supabase-backed implementation replaces it in a later phase.
abstract interface class AuthRepository {
  AuthUser? get currentUser;

  Future<AuthUser> signIn({required String email, required String password});

  Future<AuthUser> signUp({required String email, required String password});

  Future<void> sendPasswordReset({required String email});

  Future<void> signOut();
}
