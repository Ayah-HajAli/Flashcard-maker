import 'package:flutter/material.dart';
import 'flashcard.dart';

enum DeckTopic { general, language, science, history, geography, code }

extension DeckTopicX on DeckTopic {
  IconData get icon {
    switch (this) {
      case DeckTopic.general:
        return Icons.auto_stories_rounded;
      case DeckTopic.language:
        return Icons.translate_rounded;
      case DeckTopic.science:
        return Icons.science_rounded;
      case DeckTopic.history:
        return Icons.history_edu_rounded;
      case DeckTopic.geography:
        return Icons.public_rounded;
      case DeckTopic.code:
        return Icons.code_rounded;
    }
  }

  String get label {
    switch (this) {
      case DeckTopic.general:
        return 'General';
      case DeckTopic.language:
        return 'Language';
      case DeckTopic.science:
        return 'Science';
      case DeckTopic.history:
        return 'History';
      case DeckTopic.geography:
        return 'Geography';
      case DeckTopic.code:
        return 'Code';
    }
  }
}

enum DeckStyle { periwinkle, olive, blue }

class Deck {
  final String id;
  String title;
  DeckTopic topic;
  DeckStyle style;
  List<Flashcard> cards;

  Deck({
    required this.id,
    required this.title,
    required this.topic,
    required this.style,
    List<Flashcard>? cards,
  }) : cards = cards ?? [];

  int get masteredCount => cards.where((c) => c.mastered).length;
}
