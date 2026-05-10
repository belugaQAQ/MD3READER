import 'package:flutter/material.dart';

class SlideTransitionPage<T> extends Page<T> {
  final Widget child;
  final bool opaque;

  const SlideTransitionPage({
    required this.child,
    this.opaque = true,
    super.key,
    super.name,
    super.arguments,
    super.restorationId,
  });

  @override
  Route<T> createRoute(BuildContext context) {
    return PageRouteBuilder<T>(
      settings: this,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionDuration: const Duration(milliseconds: 280),
      reverseTransitionDuration: const Duration(milliseconds: 250),
      opaque: opaque,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final enterCurve = Curves.easeOutQuart;
        final exitCurve = Curves.easeInQuart;

        final slideIn = SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: enterCurve)),
          child: FadeTransition(
            opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: enterCurve),
            ),
            child: child,
          ),
        );

        final slideOut = SlideTransition(
          position: Tween<Offset>(
            begin: Offset.zero,
            end: const Offset(-0.35, 0.0),
          ).animate(CurvedAnimation(parent: secondaryAnimation, curve: exitCurve)),
          child: ScaleTransition(
            scale: Tween<double>(begin: 1.0, end: 0.85).animate(
              CurvedAnimation(parent: secondaryAnimation, curve: exitCurve),
            ),
            child: FadeTransition(
              opacity: Tween<double>(begin: 1.0, end: 0.7).animate(
                CurvedAnimation(parent: secondaryAnimation, curve: exitCurve),
              ),
              child: child,
            ),
          ),
        );

        if (secondaryAnimation.status == AnimationStatus.forward ||
            secondaryAnimation.status == AnimationStatus.completed) {
          return slideOut;
        }

        return slideIn;
      },
    );
  }
}

class FadeTransitionPage<T> extends Page<T> {
  final Widget child;
  final bool opaque;

  const FadeTransitionPage({
    required this.child,
    this.opaque = true,
    super.key,
    super.name,
    super.arguments,
    super.restorationId,
  });

  @override
  Route<T> createRoute(BuildContext context) {
    return PageRouteBuilder<T>(
      settings: this,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionDuration: const Duration(milliseconds: 200),
      reverseTransitionDuration: const Duration(milliseconds: 200),
      opaque: opaque,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final exitCurve = Curves.easeInQuart;

        final fadeIn = FadeTransition(
          opacity: animation,
          child: child,
        );

        final fadeOut = FadeTransition(
          opacity: Tween<double>(begin: 1.0, end: 0.0).animate(
            CurvedAnimation(parent: secondaryAnimation, curve: exitCurve),
          ),
          child: ScaleTransition(
            scale: Tween<double>(begin: 1.0, end: 0.95).animate(
              CurvedAnimation(parent: secondaryAnimation, curve: exitCurve),
            ),
            child: child,
          ),
        );

        if (secondaryAnimation.status == AnimationStatus.forward ||
            secondaryAnimation.status == AnimationStatus.completed) {
          return fadeOut;
        }

        return fadeIn;
      },
    );
  }
}
