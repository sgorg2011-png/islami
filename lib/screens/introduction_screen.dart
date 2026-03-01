import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_styles.dart';
import 'package:islami/screens/home/home_screen.dart';

class IntroductionScreen extends StatefulWidget {
  static const String routeName = 'introduction';

  const IntroductionScreen({super.key});

  @override
  State<IntroductionScreen> createState() => _IntroductionScreenState();
}

class _IntroductionScreenState extends State<IntroductionScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _introData = [
    {
      'image': 'assets/images/Frame 3.png',
      'title': 'Welcome To Islami App',
      'desc': '',
    },
    {
      'image': 'assets/images/Frame 3 (1).png',
      'title': 'Welcome To Islami',
      'desc': 'We Are Very Excited To Have You In Our Community',
    },
    {
      'image': 'assets/images/Frame 3 (2).png',
      'title': 'Reading the Quran',
      'desc': 'Read, and your Lord is the Most Generous',
    },
    {
      'image': 'assets/images/Frame 3 (3).png',
      'title': 'Bearish',
      'desc': 'Praise the name of your Lord, the Most High',
    },
    {
      'image': 'assets/images/img_10.png',
      'title': 'Holy Quran Radio',
      'desc':
          'You can listen to the Holy Quran Radio through the application for free and easily',
    },
  ];

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.secondaryColor,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: 1,
              child: Image.asset('assets/images/Group.png'),
            ),
          ),
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: _introData.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 120),
                    Image.asset(
                      _introData[index]['image']!,
                      height: size.height * 0.35,
                    ),
                    const SizedBox(height: 40),
                    Text(
                      _introData[index]['title']!,
                      style: AppStyles.titleStyle,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    if (_introData[index]['desc']!.isNotEmpty)
                      Text(
                        _introData[index]['desc']!,
                        textAlign: TextAlign.center,
                        style: AppStyles.descriptionStyle,
                      ),
                  ],
                ),
              );
            },
          ),

          Positioned(
            bottom: 50,
            left: 30,
            right: 30,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                _currentPage > 0
                    ? TextButton(
                        onPressed: () {
                          _pageController.previousPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOutCubic,
                          );
                        },
                        child: const Text(
                          'Back',
                          style: AppStyles.buttonTextStyle,
                        ),
                      )
                    : const SizedBox(width: 80),

                Row(
                  children: List.generate(
                    _introData.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentPage == index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: _currentPage == index
                            ? AppColors.primaryColor
                            : const Color(0xFF707070),
                      ),
                    ),
                  ),
                ),

                TextButton(
                  onPressed: () {
                    if (_currentPage < _introData.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOutCubic,
                      );
                    } else {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                      );
                    }
                  },
                  child: Text(
                    _currentPage == _introData.length - 1 ? 'Finish' : 'Next',
                    style: AppStyles.buttonTextStyle,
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
