import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/deck.dart';
import '../models/flashcard.dart';
import '../theme/app_theme.dart';
import '../widgets/retro_widgets.dart';

class DeckEditorScreen extends StatefulWidget {
  final Deck deck;
  const DeckEditorScreen({super.key, required this.deck});

  @override
  State<DeckEditorScreen> createState() => _DeckEditorScreenState();
}

class _DeckEditorScreenState extends State<DeckEditorScreen> {
  final _uuid = const Uuid();
  final _questionController = TextEditingController();
  final _answerController = TextEditingController();

  void _addCard() {
    final q = _questionController.text.trim();
    final a = _answerController.text.trim();
    if (q.isEmpty || a.isEmpty) return;
    setState(() {
      widget.deck.cards.add(Flashcard(id: _uuid.v4(), question: q, answer: a));
      _questionController.clear();
      _answerController.clear();
    });
  }

  void _deleteCard(Flashcard card) {
    setState(() => widget.deck.cards.remove(card));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        backgroundColor: AppColors.cream,
        elevation: 0,
        foregroundColor: AppColors.ink,
        title: Text(widget.deck.title, style: AppTheme.display(size: 18)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(18),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: retroDecoration(color: Colors.white),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Add a card', style: AppTheme.display(size: 16, color: AppColors.blue)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _questionController,
                    decoration: const InputDecoration(labelText: 'Front (question)'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _answerController,
                    decoration: const InputDecoration(labelText: 'Back (answer)'),
                  ),
                  const SizedBox(height: 14),
                  Align(
                    alignment: Alignment.centerRight,
                    child: RetroButton(
                      label: 'Add card',
                      icon: Icons.add_rounded,
                      onTap: _addCard,
                      color: AppColors.peach,
                      textColor: AppColors.ink,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: widget.deck.cards.isEmpty
                ? Center(
                    child: Text(
                      'No cards yet — add your first one above.',
                      style: AppTheme.body(color: Colors.grey[600]!),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    itemCount: widget.deck.cards.length,
                    itemBuilder: (context, index) {
                      final card = widget.deck.cards[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: retroDecoration(
                            color: AppColors.offwhite,
                            radius: 14,
                            shadowOffset: const Offset(4, 4),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(card.question, style: AppTheme.display(size: 14)),
                                    const SizedBox(height: 4),
                                    Text(
                                      card.answer,
                                      style: AppTheme.body(size: 12, color: Colors.grey[700]!),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.close, color: AppColors.coral),
                                onPressed: () => _deleteCard(card),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
