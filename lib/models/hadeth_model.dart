import 'package:islami/core/arabic_utils.dart';

class HadethModel {
  final String title;
  final List<String> content;
  final int index;

  HadethModel({
    required this.title,
    required this.content,
    required this.index,
  });

  String get titleClean => ArabicUtils.removeDiacritics(title);
  List<String> get contentClean =>
      content.map((line) => ArabicUtils.removeDiacritics(line)).toList();
}
