import 'package:flutter/material.dart';
import 'package:sorting_hat/components/speech_bubble.dart';
import 'package:sorting_hat/enums/sorting_state.dart';

class SortingHatView extends StatelessWidget {
  const SortingHatView({super.key, required this.state});
  final SortingState state;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 500,
        width: 500,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 325,
              height: 325,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.purpleAccent.withValues(alpha: 0.6),
                    blurRadius: 60,
                    spreadRadius: 20,
                  ),
                ],
              ),
              child: Image.asset(
                "assets/images/sorting_hat_sticker.png",
                height: 325,
              ),
            ),
            if (state == SortingState.sorting)
              const Positioned(
                top: 20,
                child: SpeechBubble(text: "Hmm... difícil..."),
              ),
          ],
        ),
      ),
    );
  }
}
