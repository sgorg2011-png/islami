import 'package:flutter/services.dart';
import 'package:islami/models/hadeth_model.dart';

class HadethData {
  static List<HadethModel> hadethList = [];

  static Future<void> loadHadeth() async {
    if (hadethList.isNotEmpty) return;

    for (int i = 1; i <= 50; i++) {
      try {
        String content = await rootBundle.loadString(
          'assets/files/Hadeeth/Hadeeth/h$i.txt',
        );
        List<String> lines = content.trim().split('\n');
        if (lines.isNotEmpty) {
          String title = lines[0].trim();
          List<String> body = lines.sublist(1);
          hadethList.add(HadethModel(title: title, content: body, index: i));
        }
      } catch (e) {
        print('Error loading hadeth $i: $e');
      }
    }
  }
}
