import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final AnimationController controller;
  const AppLogo({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final rotationAnimation = Tween<double>(begin: 0, end: 2 * 3.1416).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );

    final fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeIn),
    );

    final slideAnimation = Tween<Offset>(
      begin: const Offset(0, 2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOutBack),
    );

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Opacity(
          opacity: fadeAnimation.value,
          child: SlideTransition(
            position: slideAnimation,
            child: Transform.rotate(
              angle: rotationAnimation.value,
              child: child,
            ),
          ),
        );
      },
      child: Image.asset(
        "assets/images/graduation.png", // ✅ Make sure this path matches pubspec.yaml
        width: MediaQuery.of(context).size.width * 0.4,
      ),
    );
  }
}
