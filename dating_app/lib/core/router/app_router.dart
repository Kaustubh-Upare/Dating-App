import 'package:dating_app/core/animation/app_motion.dart';
import 'package:dating_app/core/router/app_shell.dart';
import 'package:dating_app/features/auth/presentation/auth_providers.dart';
import 'package:dating_app/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:dating_app/features/auth/presentation/screens/login_screen.dart';
import 'package:dating_app/features/auth/presentation/screens/signup_screen.dart';
import 'package:dating_app/features/chat/presentation/screens/chat_screen.dart';
import 'package:dating_app/features/calls/domain/call_mode.dart';
import 'package:dating_app/features/calls/presentation/screens/call_profile_screen.dart';
import 'package:dating_app/features/calls/presentation/screens/calls_screen.dart';
import 'package:dating_app/features/discovery/presentation/screens/discovery_screen.dart';
import 'package:dating_app/features/matches/presentation/screens/matches_screen.dart';
import 'package:dating_app/features/onboarding/presentation/age_gate_controller.dart';
import 'package:dating_app/features/onboarding/presentation/age_gate_screen.dart';
import 'package:dating_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
  final refreshListenable = _RouterRefreshListenable(ref);
  ref.onDispose(refreshListenable.dispose);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/discover',
    refreshListenable: refreshListenable,
    redirect: (context, state) {
      final isAdult = ref.read(ageGateConfirmedProvider);
      final user = ref.read(authControllerProvider);
      final location = state.matchedLocation;
      final isOnAgeGate = location == '/age-gate';
      final isOnAuthScreen =
          location == '/login' ||
          location == '/signup' ||
          location == '/forgot-password';

      if (!isAdult) {
        return isOnAgeGate ? null : '/age-gate';
      }
      if (user == null) {
        return isOnAuthScreen ? null : '/login';
      }
      if (isOnAgeGate || isOnAuthScreen) {
        return '/discover';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/age-gate',
        pageBuilder: (context, state) =>
            _fadeSlidePage(state, const AgeGateScreen()),
      ),
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) =>
            _fadeSlidePage(state, const LoginScreen()),
      ),
      GoRoute(
        path: '/signup',
        pageBuilder: (context, state) =>
            _fadeSlidePage(state, const SignUpScreen()),
      ),
      GoRoute(
        path: '/forgot-password',
        pageBuilder: (context, state) =>
            _fadeSlidePage(state, const ForgotPasswordScreen()),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/discover',
                builder: (context, state) => const DiscoveryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/calls',
                builder: (context, state) => const CallsScreen(),
                routes: [
                  // Pushed above the shell so the detail page gets the full
                  // screen and the call bar is not crowded by the tab bar.
                  GoRoute(
                    path: ':id',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => CallProfileScreen(
                      profileId: state.pathParameters['id']!,
                      mode: state.uri.queryParameters['mode'] == 'audio'
                          ? CallMode.audio
                          : CallMode.video,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/matches',
                builder: (context, state) => const MatchesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/chats',
                builder: (context, state) => const ChatScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

class _RouterRefreshListenable extends ChangeNotifier {
  _RouterRefreshListenable(Ref ref) {
    ref.listen(authControllerProvider, (_, _) => notifyListeners());
    ref.listen(ageGateConfirmedProvider, (_, _) => notifyListeners());
  }
}

Page<void> _fadeSlidePage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: AppMotion.medium,
    reverseTransitionDuration: AppMotion.fast,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(parent: animation, curve: AppMotion.enter);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.03),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}
