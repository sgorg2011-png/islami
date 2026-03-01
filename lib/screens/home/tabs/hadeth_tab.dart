import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/hadeth_data.dart';
import 'package:islami/screens/hadeth_details/hadeth_details_screen.dart';

class HadethTab extends StatefulWidget {
  const HadethTab({super.key});
  @override
  State<HadethTab> createState() => _HadethTabState();
}
class _HadethTabState extends State<HadethTab> {
  final PageController _pageController = PageController(viewportFraction: 0.8);
  @override
  void initState() {
    super.initState();
    if (HadethData.hadethList.isEmpty) {
      HadethData.loadHadeth().then((_) => setState(() {}));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 20, bottom: 20),
            child: Image.asset(AppAssets.logo, height: 120),
          ),
        ),
        Expanded(
          child: HadethData.hadethList.isEmpty
              ? const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  ),
                )
              : PageView.builder(
                  controller: _pageController,
                  itemCount: HadethData.hadethList.length,
                  itemBuilder: (context, index) {
                    var hadeth = HadethData.hadethList[index];
                    return AnimatedBuilder(
                      animation: _pageController,
                      builder: (context, child) {
                        double value = 1.0;
                        if (_pageController.position.haveDimensions) {
                          value = _pageController.page! - index;
                          value = (1 - (value.abs() * 0.2)).clamp(0.0, 1.0);
                        }
                        return Center(
                          child: SizedBox(
                            height: Curves.easeInOut.transform(value) * 500,
                            width: Curves.easeInOut.transform(value) * 350,
                            child: child,
                          ),
                        );
                      },
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            HadethDetailsScreen.routeName,
                            arguments: hadeth,
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: Center(
                                  child: Image.asset(
                                    'assets/images/img_17.png',
                                    width: 200,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 10,
                                left: 10,
                                child: Image.asset(
                                  'assets/images/img_left_corner.png',
                                  color: Colors.black.withValues(alpha: 0.7),
                                  width: 80,
                                ),
                              ),
                              Positioned(
                                top: 10,
                                right: 10,
                                child: Image.asset(
                                  'assets/images/img_right_corner.png',
                                  color: Colors.black.withValues(alpha: 0.7),
                                  width: 80,
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Image.asset(
                                  'assets/images/img_11.png',
                                  color: Colors.black.withValues(alpha: 0.4),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 40,
                                  left: 20,
                                  right: 20,
                                  bottom: 60,
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      hadeth.title,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 20),
                                    Expanded(
                                      child: Text(
                                        hadeth.content.join("\n"),
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 18,
                                          height: 1.4,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                        overflow: TextOverflow.fade,
                                        textDirection: TextDirection.rtl,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }
}
