class Flashcard {
  final String id;
  String question;
  String answer;
  bool mastered;

  Flashcard({
    required this.id,
    required this.question,
    required this.answer,
    this.mastered = false,
  });
}
