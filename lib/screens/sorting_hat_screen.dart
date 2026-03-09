import 'dart:async';
import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:sorting_hat/components/hogwarts_header.dart';
import 'package:sorting_hat/components/house_area.dart';
import 'package:sorting_hat/components/sorting_button.dart';
import 'package:sorting_hat/enums/sorting_state.dart';
import 'package:sorting_hat/models/house.dart';

class SortingHatScreen extends StatefulWidget {
  const SortingHatScreen({super.key});

  @override
  State<SortingHatScreen> createState() => _SortingHatScreenState();
}

class _SortingHatScreenState extends State<SortingHatScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  final List<House> houses = [
    House(
      name: "Grifinória",
      imagePath: "assets/images/gryffindor_1.png",
      audioPaths: ["assets/audio/chapeu_seletor_grifinoria.mp3"],
      revealDelayMs: 18 * 1000,
      color: Colors.red,
    ),

    House(
      name: "Sonserina",
      imagePath: "assets/images/slytherin_1.png",
      audioPaths: ["assets/audio/chapeu_seletor_sonserina.mp3"],
      revealDelayMs: 13 * 1000,
      color: Colors.green,
    ),

    House(
      name: "Corvinal",
      imagePath: "assets/images/ravenclaw_1.png",
      audioPaths: ["assets/audio/chapeu_seletor_corvinal.mp3"],
      revealDelayMs: 18 * 1000,
      color: Colors.blue,
    ),

    House(
      name: "Lufa-Lufa",
      imagePath: "assets/images/hufflepuff_1.png",
      audioPaths: ["assets/audio/chapeu_seletor_lufa_lufa.mp3"],
      revealDelayMs: 6 * 1000,
      color: Colors.amber,
    ),
  ];

  House? selectedHouse;
  SortingState state = SortingState.idle;

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  StreamSubscription<Duration>? _positionSub;

  Future<void> _playHouseAudio(House house) async {
    if (house.audioPaths.isEmpty) return;

    final random = Random();
    final chosenAudio =
        house.audioPaths[random.nextInt(house.audioPaths.length)];

    final assetPath = chosenAudio.startsWith("assets/")
        ? chosenAudio.substring("assets/".length)
        : chosenAudio;

    bool revealed = false;

    _positionSub?.cancel();
    _positionSub = _audioPlayer.onPositionChanged.listen((position) async {
      if (revealed) return;

      if (position.inMilliseconds >= house.revealDelayMs) {
        revealed = true;
        await _revealHouse(house);
      }
    });

    try {
      await _audioPlayer.play(AssetSource(assetPath));
    } catch (error) {
      debugPrint("Falha ao tocar audio da casa: $error");
    }
  }

  Future<void> _revealHouse(House house) async {
    if (!mounted || state != SortingState.sorting) return;

    setState(() {
      selectedHouse = house;
      state = SortingState.result;
    });

    await Future.delayed(const Duration(seconds: 10));

    if (!mounted) return;

    setState(() {
      selectedHouse = null;
      state = SortingState.idle;
    });
  }

  Future<void> sortHouse() async {
    if (state != SortingState.idle) return;

    setState(() {
      state = SortingState.sorting;
      selectedHouse = null;
    });

    await Future.delayed(const Duration(seconds: 3));

    final random = Random();
    final house = houses[random.nextInt(houses.length)];

    await _playHouseAudio(house);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0c0c1e),
      body: SafeArea(
        child: Column(
          children: [
            const HogwartsHeader(),
            Expanded(
              child: HouseArea(house: selectedHouse, state: state),
            ),
            SortingButton(onPressed: sortHouse, state: state),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
