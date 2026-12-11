import 'package:dating_app/features/auth/domain/auth_exception.dart';
import 'package:dating_app/features/auth/domain/auth_repository.dart';
import 'package:dating_app/features/auth/domain/auth_user.dart';

/// TEMPORARY in-memory authentication for Phase 2.
///
/// Accounts and sessions live only in memory and are lost when the app
/// restarts. This is intentionally not a real auth implementation: it exists
/// so the onboarding and auth UI can be built and tested without a backend.
class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({
    this.latency = const Duration(milliseconds: 700),
    AuthUser? initialUser,
  }) : _currentUser = initialUser {
    if (initialUser != null) {
      _accounts[initialUser.email] = _Account(
        password: demoPassword,
        user: initialUser,
      );
    }
  }

  static const demoEmail = 'demo@dating.app';
  static const demoPassword = 'password123';

  final Duration latency;

  final Map<String, _Account> _accounts = {
    demoEmail: const _Account(
      password: demoPassword,
      user: AuthUser(id: 'demo-user', email: demoEmail),
    ),
  };

  AuthUser? _currentUser;

  @override
  AuthUser? get currentUser => _currentUser;

  @override
  Future<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(latency);
    final account = _accounts[_normalize(email)];
    if (account == null || account.password != password) {
      throw const AuthException('Incorrect email or password.');
    }
    _currentUser = account.user;
    return account.user;
  }

  @override
  Future<AuthUser> signUp({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(latency);
    final normalized = _normalize(email);
    if (_accounts.containsKey(normalized)) {
      throw const AuthException('An account with that email already exists.');
    }
    final user = AuthUser(
      id: 'local-${_accounts.length + 1}',
      email: normalized,
    );
    _accounts[normalized] = _Account(password: password, user: user);
    _currentUser = user;
    return user;
  }

  @override
  Future<void> sendPasswordReset({required String email}) async {
    await Future<void>.delayed(latency);
    // Fake: no email is sent. Always resolving avoids revealing which
    // addresses have accounts.
  }

  @override
  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    _currentUser = null;
  }

  String _normalize(String email) => email.trim().toLowerCase();
}

class _Account {
  const _Account({required this.password, required this.user});

  final String password;
  final AuthUser user;
}
