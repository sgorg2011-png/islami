import 'package:flutter/services.dart';

class QuranData {
  static Map<int, List<String>> verses = {};

  static Future<void> loadSura(int index) async {
    if (verses.containsKey(index)) return;
    try {
      String content = await rootBundle.loadString(
        'assets/files/Suras/Suras/$index.txt',
      );
      verses[index] = content
          .trim()
          .split('\n')
          .where((line) => line.trim().isNotEmpty)
          .toList();
    } catch (e) {
      print('Error loading sura $index: $e');
    }
  }
}
