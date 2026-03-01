import 'package:flutter/material.dart';

import 'package:islami/core/app_colors.dart';
import 'package:islami/models/hadeth_model.dart';

class HadethDetailsScreen extends StatelessWidget {
  static const String routeName = 'hadeth_details';
  const HadethDetailsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    var hadeth = ModalRoute.of(context)!.settings.arguments as HadethModel;
    var size = MediaQuery.of(context).size;
    double mosqueHeight = size.height * 0.11;
    return Scaffold(
      backgroundColor: const Color(0xFF202020),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Text(
          "Hadith ${hadeth.index}",
          style: const TextStyle(
            color: AppColors.primaryColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: AppColors.primaryColor),
      ),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset('assets/images/img_left_corner.png', width: 80),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Image.asset('assets/images/img_right_corner.png', width: 80),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Text(
                  hadeth.title,
                  style: const TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      hadeth.content.join("\n"),
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 24,
                        height: 1.8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: mosqueHeight),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Image.asset(
                'assets/images/img_11.png',
                fit: BoxFit.fill,
                height: mosqueHeight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
