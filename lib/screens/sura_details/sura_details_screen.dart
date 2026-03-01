import 'package:flutter/material.dart';

import 'package:islami/core/app_colors.dart';
import 'package:islami/core/quran_data.dart';
import 'package:islami/models/sura_model.dart';

class SuraDetailsScreen extends StatefulWidget {
  static const String routeName = 'sura_details';
  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses = [];

  @override
  Widget build(BuildContext context) {
    var sura = ModalRoute.of(context)!.settings.arguments as SuraModel;
    if (verses.isEmpty) {
      loadFileData(sura.index);
    }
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
          sura.englishName,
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
          verses.isEmpty
              ? const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Text(
                        sura.arabicName,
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
                            _formatVerses(verses),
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

  String _formatVerses(List<String> versesList) {
    String formatted = "";
    for (int i = 0; i < versesList.length; i++) {
      formatted += versesList[i].trim() + " [${i + 1}] ";
    }
    return formatted.trim();
  }

  void loadFileData(int index) async {
    await QuranData.loadSura(index);
    setState(() {
      verses = QuranData.verses[index] ?? [];
    });
  }
}
