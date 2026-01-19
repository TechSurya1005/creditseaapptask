import 'package:creaditsea/features/auth/view/authFlowView.dart';
import 'package:creaditsea/features/auth/view/signInPage.dart';
import 'package:creaditsea/features/loanCalculator/view/loanCalculatorView.dart';
import 'package:creaditsea/features/profile/view/ProfileView.dart';
import 'package:creaditsea/features/splash/view/SplasScreen.dart';
import 'package:creaditsea/app/routes/AppRoutes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppGoRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: AppRouteNames.splash,
        builder: (context, state) => SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.authFlowView,
        name: AppRouteNames.authFlowView,
        builder: (context, state) => AuthFlowView(),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: AppRouteNames.login,
        builder: (context, state) => SignInPage(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        name: AppRouteNames.profile,
        builder: (context, state) =>
            ProfileView(routeFrom: state.extra as String? ?? ''),
      ),
      GoRoute(
        path: AppRoutes.loanCalculator,
        name: AppRouteNames.loanCalculator,
        builder: (context, state) => LoanCalculatorView(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text("404 - Page Not Found"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.errorContainer,
        foregroundColor: Theme.of(context).colorScheme.onErrorContainer,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              color: Theme.of(context).colorScheme.error,
              size: 80,
            ),
            const SizedBox(height: 16),
            Text(
              "Oops! Page not found.",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "The route \"${state.uri.path}\" does not exist.",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                // Navigate back to home or splash
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              icon: const Icon(Icons.home),
              label: const Text("Go to Home"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
