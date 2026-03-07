import 'package:flutter/material.dart';
import 'package:sorting_hat/models/house.dart';

class HouseView extends StatelessWidget {
  const HouseView({super.key, required this.house});
  final House? house;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: house!.color.withValues(alpha: 0.6),
              blurRadius: 40,
              spreadRadius: 10,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (house == null)
              Image.asset('assets/images/hogwarts.png', height: 200)
            else ...[
              Image.asset(house!.imagePath, height: 200),
              const SizedBox(height: 20),
              Text(
                house!.name,
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: house!.color,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
