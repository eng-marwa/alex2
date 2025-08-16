extension StringExtension on String {
  String getFirstLetter() {
    if (trim().isEmpty) {
      return this;
    } else {
      List<String> words = this.split(' ');
      if (words.length == 1) {
        return words[0].toUpperCase();
      } else {
        return '${words.first[0].toUpperCase()}${words.last[0].toUpperCase()}';
      }
    }
  }
}
