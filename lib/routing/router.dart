import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/home/home_screen.dart';
import '../features/journal/journal_reflection_screen.dart';
import '../features/journal/journal_screen.dart';
import '../features/loslassen/breathing_exercise_screen.dart';
import '../features/loslassen/exercise_done_screen.dart';
import '../features/loslassen/loslassen_screen.dart';
import '../features/premium/paywall_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/reset/activation_screen.dart';
import '../features/reset/checkin_screen.dart';
import '../features/reset/reset_done_screen.dart';
import '../features/reset/suggestion_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/tomorrow/edit_tomorrow_screen.dart';
import '../shared/widgets/app_shell.dart';
import '../state/subscription.dart';
import 'routes.dart';

final _rootKey = GlobalKey<NavigatorState>();

/// Route → feature that must be unlocked to open it. The router redirects to
/// the paywall when the feature is locked, so screens never check this.
const _gatedRoutes = {
  Routes.reset: PaidFeature.threeMinuteReset,
};

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootKey,
    initialLocation: Routes.home,
    redirect: (context, state) {
      final path = state.matchedLocation;
      for (final MapEntry(key: prefix, value: feature)
          in _gatedRoutes.entries) {
        if (path.startsWith(prefix) && !ref.read(canUseProvider(feature))) {
          return Routes.premium;
        }
      }
      return null;
    },
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.home,
              builder: (_, __) => const HomeScreen(),
              routes: [
                GoRoute(
                  path: 'loslassen',
                  builder: (_, __) => const LoslassenScreen(),
                  routes: [
                    GoRoute(
                      path: 'uebung',
                      builder: (_, __) => const BreathingExerciseScreen(),
                      routes: [
                        GoRoute(
                            path: 'fertig',
                            builder: (_, __) => const ExerciseDoneScreen()),
                      ],
                    ),
                    GoRoute(
                      path: 'reset',
                      builder: (_, __) => const CheckinScreen(),
                      routes: [
                        GoRoute(
                          path: 'vorschlag',
                          builder: (_, __) => const SuggestionScreen(),
                        ),
                        GoRoute(
                          path: 'aktivierung',
                          builder: (_, __) => const ActivationScreen(),
                        ),
                        GoRoute(
                            path: 'fertig',
                            builder: (_, __) => const ResetDoneScreen()),
                      ],
                    ),
                  ],
                ),
                GoRoute(
                  path: 'gedanken',
                  builder: (_, __) => const JournalScreen(),
                  routes: [
                    GoRoute(
                      path: 'reflexion',
                      builder: (_, __) => const JournalReflectionScreen(),
                    ),
                  ],
                ),
                GoRoute(
                  path: 'morgen',
                  builder: (_, __) => const EditTomorrowScreen(),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: Routes.du, builder: (_, __) => const ProfileScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.einstellungen,
              builder: (_, __) => const SettingsScreen(),
            ),
          ]),
        ],
      ),
      GoRoute(
        path: Routes.premium,
        parentNavigatorKey: _rootKey,
        pageBuilder: (_, __) => const MaterialPage(
          fullscreenDialog: true,
          child: PaywallScreen(),
        ),
      ),
    ],
  );
});
