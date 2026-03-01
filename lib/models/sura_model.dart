import 'package:islami/core/arabic_utils.dart';

class SuraModel {
  final String englishName;
  final String arabicName;
  final String numberOfVerses;
  final int index;

  SuraModel({
    required this.englishName,
    required this.arabicName,
    required this.numberOfVerses,
    required this.index,
  });

  String get arabicNameClean => ArabicUtils.removeDiacritics(arabicName);
}
