import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:likeminds_admin/constant/api/api_client.dart';
import 'package:likeminds_admin/constant/api/login_api.dart';
import 'package:likeminds_admin/pages/aut/login.dart';
import 'package:likeminds_admin/pages/aut/otp_screen.dart';
import 'package:likeminds_admin/pages/aut/setup_password_screen.dart';
import 'package:likeminds_admin/pages/dashboard_screen.dart';
import 'package:likeminds_admin/pages/eros_screen.dart';
import 'package:likeminds_admin/pages/manage_admin_screen/admin_view_screen.dart';
import 'package:likeminds_admin/pages/user_screen/users_screen.dart';
import 'package:likeminds_admin/widgets/dashboard_widgets/desktop_dashboard.dart';
import 'package:likeminds_admin/widgets/manage_admin_widget/create_admin.dart';
import 'package:likeminds_admin/widgets/manage_admin_widget/create_admin_role.dart';
import 'package:likeminds_admin/widgets/manage_admin_widget/resend_admin_setup_email.dart';
import 'package:likeminds_admin/widgets/settings_widgets/settings_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',

  /// AUTO LOGIN CHECK
  ///
  redirect: (context, state) async {
    final loggedIn = await AuthService.isLoggedIn();
    final location = state.matchedLocation;

    final isLogin = location == '/login';
    final isValidate = location == '/admin/auth/password/setup';
    final isSetup = location == '/setup-password';

    /// Allow password setup flow WITHOUT login
    if (isValidate || isSetup) {
      final uri = Uri.base;
      String? uid = uri.queryParameters['uid'];
      String? token = uri.queryParameters['token'];

      // fallback to sessionStorage (important for refresh)
      uid ??= SetupSession.uid;
      token ??= SetupSession.token;

      // block if params missing
      if (uid == null || token == null) return '/login';

      /// save once
      SetupSession.save(uid, token);

      // only validate on validate route
      if (isValidate) {
        final isValid = await ApiClient.validateSetupLink(
          uid: uid,
          token: token,
        );

        if (isValid) {
          return '/setup-password';
        } else {
          SetupSession.clear();
          return '/login';
        }
      }

      return null; // allow setup page
    }

    /// Normal auth flow
    if (!loggedIn && !isLogin) return '/login';
    if (loggedIn && isLogin) return '/dashboard';

    return null;
  },
  // redirect: (context, state) async {
  //   final loggedIn = await AuthService.isLoggedIn();
  //   final loggingIn = state.matchedLocation == '/login';

  //   if (!loggedIn && !loggingIn) return '/login';
  //   if (loggedIn && loggingIn) return '/dashboard';

  //   return null;

  //   // // If not logged in → always go to login
  //   // if (!loggedIn && !loggingIn) return '/login';

  //   // // If already logged in → prevent going back to login
  //   // if (loggedIn && loggingIn) return '/dashboard';

  //   // return null;
  // },
  routes: [
    // Validate user admin after creation from email
    GoRoute(
      path: '/admin/auth/password/setup',
      builder: (context, state) =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
    ),
    GoRoute(
      path: '/setup-password',
      builder: (context, state) => const SetupPasswordScreen(),
    ),

    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
    ShellRoute(
      builder: (context, state, child) {
        return DashboardShell(child: child);
      },
      routes: [
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => const DesktopDashboardHome(),
        ),
        GoRoute(
          path: '/users',
          builder: (context, state) => const UsersScreen(),

          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const Otpscreen(),
            ),
          ],
        ),
        GoRoute(path: '/eros', builder: (context, state) => const ErosScreen()),
        GoRoute(
          path: '/manage-admins',
          builder: (context, state) => const AdminViewScreen(),
          routes: [
            GoRoute(
              path: 'create-admin',
              builder: (context, state) => AdminCreationScreen(),
              routes: [
                GoRoute(
                  path: 'create-admin-role',
                  builder: (context, state) => const CreateAdminRole(),
                ),
              ],
            ),
            GoRoute(
              path: 'resend-setup-email',
              builder: (context, state) => const ResendAdminSetupEmail(),
            ),
          ],
        ),

        GoRoute(
          path: '/settings',
          builder: (context, state) => const EnhancedSettingsScreen(),
        ),
      ],
    ),
  ],
);
