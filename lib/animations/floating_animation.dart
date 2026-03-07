import 'package:flutter/material.dart';
import 'dart:math';

class FloatingAnimation extends StatefulWidget {
  const FloatingAnimation({super.key, required this.child});

  final Widget child;

  @override
  State<FloatingAnimation> createState() => _FloatingAnimationState();
}

class _FloatingAnimationState extends State<FloatingAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final offsetY = sin(controller.value * 2 * pi) * 10;

        return Transform.translate(offset: Offset(0, offsetY), child: child);
      },
      child: widget.child,
    );
  }
}
