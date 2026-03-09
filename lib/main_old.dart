import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const SortingHatApp());
}

class SortingHatApp extends StatelessWidget {
  const SortingHatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Chapéu Seletor",
      theme: ThemeData(brightness: Brightness.dark, fontFamily: "Cinzel"),
      home: const SortingHatScreen(),
    );
  }
}

class SortingHatScreen extends StatefulWidget {
  const SortingHatScreen({super.key});

  @override
  State<SortingHatScreen> createState() => _SortingHatScreenState();
}

class _SortingHatScreenState extends State<SortingHatScreen>
    with TickerProviderStateMixin {
  final List<House> houses = const [
    House("Grifinória", "assets/images/gryffindor_1.png", Colors.red),
    House("Sonserina", "assets/images/slytherin_1.png", Colors.green),
    House("Corvinal", "assets/images/ravenclaw_1.png", Colors.blue),
    House("Lufa-Lufa", "assets/images/hufflepuff_1.png", Colors.amber),
  ];

  House? selectedHouse;
  bool sorting = false;

  late AnimationController hatController;
  late AnimationController glowController;

  @override
  void initState() {
    super.initState();

    hatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
  }

  Future<void> sortHouse() async {
    if (sorting) return;

    setState(() {
      sorting = true;
      selectedHouse = null;
    });

    hatController.repeat(reverse: true);

    await Future.delayed(const Duration(seconds: 3));

    final random = Random();
    final house = houses[random.nextInt(houses.length)];

    hatController.stop();

    setState(() {
      selectedHouse = house;
      sorting = false;
    });

    glowController.repeat(reverse: true);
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
              child: HouseArea(
                house: selectedHouse,
                sorting: sorting,
                hatController: hatController,
                glowController: glowController,
              ),
            ),
            SortingButton(onPressed: sortHouse, sorting: sorting),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class House {
  final String name;
  final String image;
  final Color color;

  const House(this.name, this.image, this.color);
}

class HogwartsHeader extends StatelessWidget {
  const HogwartsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        const Text(
          "HarryPotter",
          style: TextStyle(
            fontSize: 96,
            //fontWeight: FontWeight.bold,
            fontFamily: "HarryPotter",
          ),
        ),
        const Text(
          "e o chapéu seletor",
          style: TextStyle(
            fontSize: 18,
            fontFamily: "CinzelDecorative",
            fontWeight: FontWeight.bold,
            //fontFamily: "HarryPotter",
          ),
        ),
      ],
    );
  }
}

class HouseArea extends StatelessWidget {
  final House? house;
  final bool sorting;
  final AnimationController hatController;
  final AnimationController glowController;

  const HouseArea({
    super.key,
    required this.house,
    required this.sorting,
    required this.hatController,
    required this.glowController,
  });

  @override
  Widget build(BuildContext context) {
    if (house == null) {
      return Center(
        child: SizedBox(
          height: 500,
          width: 500,
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedBuilder(
                animation: glowController,
                builder: (context, child) {
                  return Container(
                    width: 260,
                    height: 260,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purpleAccent.withOpacity(0.6),
                          blurRadius: 60 * glowController.value + 20,
                          spreadRadius: 20 * glowController.value,
                        ),
                      ],
                    ),
                  );
                },
              ),

              AnimatedBuilder(
                animation: hatController,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: sin(hatController.value * pi) * 0.2,
                    child: child,
                  );
                },
                child: Image.asset(
                  "assets/images/sorting_hat_sticker.png",
                  height: 325,
                ),
              ),

              if (sorting)
                const Positioned(
                  top: 20,
                  child: SpeechBubble(text: "Hmm... difícil..."),
                ),
            ],
          ),
        ),
      );
    }

    return Center(
      child: AnimatedBuilder(
        animation: glowController,
        builder: (context, child) {
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: house!.color.withOpacity(0.6),
                  blurRadius: 40 * glowController.value + 20,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: child,
          );
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(house!.image, height: 200),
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
        ),
      ),
    );
  }
}

class SortingButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool sorting;

  const SortingButton({
    super.key,
    required this.onPressed,
    required this.sorting,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF5D4037),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/icone_chapeu_seletor.png",
              height: 40,
              color: Colors.white,
            ),
            const SizedBox(width: 12),
            Text(
              sorting ? "Pensando..." : "Descobrir minha casa",
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}

class SpeechBubble extends StatelessWidget {
  final String text;

  const SpeechBubble({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
