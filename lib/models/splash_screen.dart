import 'dart:async';
import 'package:flutter/material.dart';
import 'package:islami/models/splash/pages/second_splash_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = 'splash_screen';

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _leftAnimation;
  late Animation<Offset> _rightAnimation;
  late Animation<Offset> _topAnimation;
  late Animation<Offset> _bottomAnimation;
  late Animation<double> _logoAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Light slide from left
    _leftAnimation =
        Tween<Offset>(begin: const Offset(-0.5, 0), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.0, 0.8, curve: Curves.easeOutCubic),
          ),
        );

    // Light slide from right
    _rightAnimation =
        Tween<Offset>(begin: const Offset(0.5, 0), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.0, 0.8, curve: Curves.easeOutCubic),
          ),
        );

    // Light slide from top
    _topAnimation =
        Tween<Offset>(begin: const Offset(0, -0.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.0, 0.8, curve: Curves.easeOutCubic),
          ),
        );

    // Light slide from bottom
    _bottomAnimation =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.0, 0.8, curve: Curves.easeOutCubic),
          ),
        );

    // Logo Fade/Scale
    _logoAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.4, 1.0, curve: Curves.easeIn),
    );

    // Delay start to ensure view is ready on real device
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        _controller.forward();
      }
    });

    // Seamless navigation to SECOND splash screen after 4 seconds
    Timer(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                const SecondSplashScreen(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
            transitionDuration: const Duration(milliseconds: 800),
          ),
        );
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage('assets/images/img_5.png'), context);
    precacheImage(const AssetImage('assets/images/img_16.png'), context);
    precacheImage(const AssetImage('assets/images/img_19.png'), context);
    precacheImage(const AssetImage('assets/images/img_15.png'), context);
    precacheImage(const AssetImage('assets/images/islami_logo.png'), context);
    precacheImage(const AssetImage('assets/images/img_20.png'), context);
    precacheImage(const AssetImage('assets/images/route_logo.png'), context);
    // Also pre-cache Second Splash assets for zero delay
    precacheImage(const AssetImage('assets/images/OBJECTS.png'), context);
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
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. Background Image
          Positioned.fill(
            child: Image.asset('assets/images/img_5.png', fit: BoxFit.cover),
          ),

          // 2. Top Center - Mosque Silhouette
          SlideTransition(
            position: _topAnimation,
            child: FadeTransition(
              opacity: _controller,
              child: Align(
                alignment: Alignment.topCenter,
                child: Image.asset(
                  'assets/images/img_16.png',
                  width: size.width * 0.8,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          // 3. Top Left - Floral Pattern
          Positioned(
            top: 150,
            left: 0,
            child: SlideTransition(
              position: _leftAnimation,
              child: FadeTransition(
                opacity: _controller,
                child: Image.asset(
                  'assets/images/img_19.png',
                  width: size.width * 0.25,
                ),
              ),
            ),
          ),

          // 4. Top Right - Lantern
          Positioned(
            top: 0,
            right: -12,
            child: SlideTransition(
              position: _rightAnimation,
              child: FadeTransition(
                opacity: _controller,
                child: Image.asset(
                  'assets/images/img_15.png',
                  width: size.width * 0.25,
                ),
              ),
            ),
          ),

          // 5. Center - Islami Logo
          Center(
            child: FadeTransition(
              opacity: _logoAnimation,
              child: Image.asset(
                'assets/images/islami_logo.png',
                width: size.width * 0.45,
              ),
            ),
          ),

          // 6. Bottom Right - Floral Pattern
          Positioned(
            bottom: 30,
            right: 0,
            child: SlideTransition(
              position: _rightAnimation,
              child: FadeTransition(
                opacity: _controller,
                child: Image.asset(
                  'assets/images/img_20.png',
                  width: size.width * 0.3,
                ),
              ),
            ),
          ),

          // 7. Bottom Center - Route Logo and Text
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: SlideTransition(
              position: _bottomAnimation,
              child: FadeTransition(
                opacity: _controller,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/route_logo.png',
                      width: size.width * 0.4, // EXACT size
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
            ),
          ),
        ],
      ),
    );
  }
}
