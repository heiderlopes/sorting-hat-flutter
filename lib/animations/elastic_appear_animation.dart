import 'package:flutter/material.dart';

class ElasticAppearAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const ElasticAppearAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 900),
  });

  @override
  State<ElasticAppearAnimation> createState() => _ElasticAppearAnimationState();
}

class _ElasticAppearAnimationState extends State<ElasticAppearAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> scale;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(vsync: this, duration: widget.duration);

    scale = CurvedAnimation(parent: controller, curve: Curves.elasticOut);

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
