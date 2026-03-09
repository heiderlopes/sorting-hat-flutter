import 'package:flutter/material.dart';
import 'dart:math';

import 'package:sorting_hat/animations/glow_effect.dart';

class PulseAnimation extends StatefulWidget {
  const PulseAnimation({super.key, required this.child});

  final Widget child;

  @override
  State<PulseAnimation> createState() => _PulseAnimationState();
}

class _PulseAnimationState extends State<PulseAnimation>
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
        final scale = 1 + sin(controller.value * 2 * pi) * 0.05;

        return Transform.scale(scale: scale, child: child);
      },
      child: widget.child,
    );
  }
}
