import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int _counter = 0;
  double _rotationAngle = 0;
  int _dhikrIndex = 0;

  final List<String> _dhikrList = [
    "سُبْحَانَ اللَّهِ",
    "الْحَمْدُ لِلَّهِ",
    "اللَّهُ أَكْبَرُ",
    "لا حَوْلَ وَلا قُوَّةَ إِلاَّ بِاللَّهِ",
  ];

  void _onSebhaTap(Size size) {
    setState(() {
      _counter++;
      double radius = (size.height * 0.46) / 2;
      double angleIncrement = 40.40 / radius;
      _rotationAngle += angleIncrement;

      if (_counter % 33 == 0) {
        _counter = 0;
        _dhikrIndex = (_dhikrIndex + 1) % _dhikrList.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Stack(
      children: [
        Positioned(
          top: 10,
          left: 0,
          right: 0,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(AppAssets.logo, height: 120, fit: BoxFit.contain),
              const SizedBox(height: 5),
              const Text(
                "سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        Positioned(
          top: size.height * 0.38,
          left: 0,
          right: 0,
          child: GestureDetector(
            onTap: () => _onSebhaTap(size),
            behavior: HitTestBehavior.opaque,
            child: Stack(
              alignment: Alignment.topCenter,
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: -size.height * 0.115,
                  left: 5,
                  right: 0,
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.only(
                      left: 70,
                    ),
                    child: Image.asset(
                      AppAssets.sebhaHead,
                      height: size.height * 0.13,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: _rotationAngle / (2 * 3.141592653589793),
                  duration: const Duration(milliseconds: 300),
                  child: Image.asset(
                    AppAssets.sebhaBody,
                    height: size.height * 0.46,
                    fit: BoxFit.contain,
                  ),
                ),
                Positioned.fill(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      Text(
                        _dhikrList[_dhikrIndex],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "$_counter",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
