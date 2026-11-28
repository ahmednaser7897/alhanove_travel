const List<String> _arabicIndicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

extension LocalizedDigits on String {
  /// Replaces Latin digits with Arabic-Indic ones (٠-٩).
  String toArabicDigits() {
    final buffer = StringBuffer();
    for (final unit in runes) {
      final char = String.fromCharCode(unit);
      final digit = int.tryParse(char);
      buffer.write(digit == null ? char : _arabicIndicDigits[digit]);
    }
    return buffer.toString();
  }

  /// Arabic-Indic digits when [isArabic], the string as is otherwise.
  String localizedDigits(bool isArabic) => isArabic ? toArabicDigits() : this;
}
