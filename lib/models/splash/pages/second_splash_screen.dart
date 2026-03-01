import 'dart:async';
import 'package:flutter/material.dart';

import 'package:islami/screens/introduction_screen.dart';

class SecondSplashScreen extends StatefulWidget {
  static const String routeName = 'second_splash';
  const SecondSplashScreen({super.key});
  @override
  State<SecondSplashScreen> createState() => _SecondSplashScreenState();
}
class _SecondSplashScreenState extends State<SecondSplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _controller.forward();
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const IntroductionScreen()),
        );
      }
    });
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage('assets/images/OBJECTS.png'), context);
    precacheImage(const AssetImage('assets/images/route_logo.png'), context);
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xFF202020),
      body: Stack(
        children: [
          Center(
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: FadeTransition(
                opacity: _controller,
                child: Image.asset(
                  'assets/images/OBJECTS.png',
                  width: size.width * 0.5,
                ),
              ),
            ),
          ),


          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/route_logo.png',
                  width: size.width * 0.4,
                ),

                const Text(
                  'Training center & innovation space',
                  style: TextStyle(
                    color: Color(0xFFE2BE7F),
                    fontSize: 8,
                    fontWeight: FontWeight.w100,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Supervised by Mohamed Nabil',
                  style: TextStyle(
                    color: Color(0xFFE2BE7F),
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
