import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../animations/slide_page_route.dart';
import '../../screens/home/home_shell.dart';
import '../../screens/reviews/review_slides_screen.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/submission/submission_panel_screen.dart';

class AppRoutes {
  AppRoutes._();
  static const String splash = '/splash';
  static const String home = '/';
  static const String reviewSlides = '/reviews/slides';
  static const String submission = '/submission';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const SplashScreen(),
        transitionDuration: const Duration(milliseconds: 0),
        transitionsBuilder: (context, animation, secondary, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    ),
    GoRoute(
      path: AppRoutes.home,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const HomeShell(),
        transitionDuration: const Duration(milliseconds: 600),
        transitionsBuilder: (context, animation, secondary, child) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.96, end: 1.0).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
              child: child,
            ),
          );
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.reviewSlides,
      pageBuilder: (context, state) => slideTransitionPage(
        key: state.pageKey,
        child: const ReviewSlidesScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.submission,
      pageBuilder: (context, state) => slideTransitionPage(
        key: state.pageKey,
        child: const SubmissionPanelScreen(),
      ),
    ),
  ],
);
