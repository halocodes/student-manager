
class Formatters {
  Formatters._();

 static String formatGrade(String grade) {
  return grade
      .split(' ')
      .map((word) =>
          word[0].toUpperCase() + word.substring(1).toLowerCase())
      .join(' ');
}

}



