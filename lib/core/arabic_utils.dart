class ArabicUtils {
  static String removeDiacritics(String text) {
    final regExp = RegExp(r'[\u064B-\u0652]');
    String result = text.replaceAll(regExp, '');
    result = result.replaceAll(RegExp(r'[أإآ]'), 'ا');
    result = result.replaceAll('ة', 'ه');

    return result;
  }
}
