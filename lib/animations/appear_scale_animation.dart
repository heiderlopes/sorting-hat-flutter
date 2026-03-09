import 'package:flutter/material.dart';

class AppearScaleAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const AppearScaleAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 600),
  });

  @override
  State<AppearScaleAnimation> createState() => _AppearScaleAnimationState();
}

class _AppearScaleAnimationState extends State<AppearScaleAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> scale;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(vsync: this, duration: widget.duration);

    scale = CurvedAnimation(
      parent: controller,
      curve: Curves.easeOutBack, // efeito mais natural
    );

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(scale: scale, child: widget.child);
  }
}
