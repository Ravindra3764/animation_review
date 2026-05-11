import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SlidePageRoute extends PageRouteBuilder {
  final Widget page;
  final bool reverse;

  SlidePageRoute({required this.page, this.reverse = false})
    : super(
        transitionDuration: const Duration(milliseconds: 520),
        reverseTransitionDuration: const Duration(milliseconds: 520),
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return _slideWithParallax(
            animation: animation,
            secondaryAnimation: secondaryAnimation,
            reverse: reverse,
            child: child,
          );
        },
      );
}

Page<T> slideTransitionPage<T>({
  required LocalKey key,
  required Widget child,
  bool reverse = false,
}) {
  return CustomTransitionPage<T>(
    key: key,
    child: child,
    transitionDuration: const Duration(milliseconds: 520),
    reverseTransitionDuration: const Duration(milliseconds: 520),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return _slideWithParallax(
        animation: animation,
        secondaryAnimation: secondaryAnimation,
        reverse: reverse,
        child: child,
      );
    },
  );
}

Widget _slideWithParallax({
  required Animation<double> animation,
  required Animation<double> secondaryAnimation,
  required bool reverse,
  required Widget child,
}) {
  final beginOffset = reverse
      ? const Offset(-1.0, 0.0)
      : const Offset(1.0, 0.0);

  // Incoming page: slide in
  final inTween = Tween<Offset>(
    begin: beginOffset,
    end: Offset.zero,
  ).chain(CurveTween(curve: Curves.easeInOutCubic));

  // Outgoing page: drift the opposite direction (parallax) + scale down slightly
  final outOffset = reverse ? const Offset(0.25, 0) : const Offset(-0.25, 0);
  final outTween = Tween<Offset>(
    begin: Offset.zero,
    end: outOffset,
  ).chain(CurveTween(curve: Curves.easeInOutCubic));

  final scaleTween = Tween<double>(
    begin: 1.0,
    end: 0.92,
  ).chain(CurveTween(curve: Curves.easeOut));

  return SlideTransition(
    position: secondaryAnimation.drive(outTween),
    child: ScaleTransition(
      scale: secondaryAnimation.drive(scaleTween),
      child: SlideTransition(
        position: animation.drive(inTween),
        child: child,
      ),
    ),
  );
}
