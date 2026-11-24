import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'data/mock_data.dart';
import 'widgets/app_shell.dart';
import 'screens/auth_screen.dart';
import 'screens/jobs_screen.dart';
import 'screens/vacancy_details_screen.dart';
import 'screens/application_form_screen.dart';
import 'screens/applications_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/saved_jobs_screen.dart';

final router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const AuthScreen(),
    ),

    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AppShell(
          navigationShell: navigationShell,
        );
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/jobs',
              builder: (context, state) => const JobsScreen(),
              routes: [
                GoRoute(
                  path: 'apply',
                  builder: (context, state) {
                    return const ApplicationFormScreen();
                  },
                ),
                GoRoute(
                  path: 'saved',
                  builder: (context, state) => const SavedJobsScreen(),
                ),
                GoRoute(
                  path: ':id',
                  builder: (context, state) {
                    final id = int.parse(
                      state.pathParameters['id']!,
                    );

                    return VacancyDetailsScreen(id: id);
                  },
                ),
              ],
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/applications',
              builder: (context, state) {
                return const ApplicationsScreen();
              },
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) {
                return const ProfileScreen();
              },
            ),
          ],
        ),
      ],
    ),
  ],
);