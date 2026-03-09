import 'package:flutter/material.dart';
import 'package:sorting_hat/animations/appear_scale_animation.dart';
import 'package:sorting_hat/animations/elastic_appear_animation.dart';
import 'package:sorting_hat/animations/floating_animation.dart';
import 'package:sorting_hat/animations/glow_effect.dart';
import 'package:sorting_hat/animations/pulse_animation.dart';
import 'package:sorting_hat/components/house_view.dart';
import 'package:sorting_hat/components/sorting_hat_view.dart';
import 'package:sorting_hat/enums/sorting_state.dart';
import 'package:sorting_hat/models/house.dart';

class HouseArea extends StatelessWidget {
  final House? house;
  final SortingState state;

  const HouseArea({super.key, required this.house, required this.state});

  @override
  Widget build(BuildContext context) {
    if (state == SortingState.idle || state == SortingState.sorting) {
      return FloatingAnimation(child: SortingHatView(state: state));
    }

    //return PulseAnimation(child: HouseView(house: house));
    //return AppearScaleAnimation(
    return ElasticAppearAnimation(
      child: GlowEffect(
        color: house!.color,
        child: HouseView(house: house),
      ),
    );
  }
}
