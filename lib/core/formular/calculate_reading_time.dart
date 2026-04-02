int calculateReadingTime(String content) {
  final wordCount = content
      .split(RegExp(r'\s+'))
      .length;

  final readingTime = wordCount / 225;
  return readingTime.ceil(); //ceil: lam tron len so lon nhat co the
}