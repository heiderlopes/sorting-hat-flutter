import 'package:flutter/services.dart';

class House {
  final String name;
  final String imagePath;
  final List<String> audioPaths;
  final int revealDelayMs;
  final Color color;

  House({
    required this.name,
    required this.imagePath,
    required this.audioPaths,
    required this.revealDelayMs,
    required this.color,
  });
}
