import 'package:flutter/material.dart';
import '../models/deck.dart';
import '../models/flashcard.dart';
import '../theme/app_theme.dart';
import '../widgets/retro_widgets.dart';
import '../widgets/flip_card.dart';

class StudyScreen extends StatefulWidget {
  final Deck deck;
  final VoidCallback onSessionComplete;

  const StudyScreen({
    super.key,
    required this.deck,
    required this.onSessionComplete,
  });

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  late List<Flashcard> _queue;
  late int _total;
  bool _flipped = false;
  bool _reported = false;

  @override
  void initState() {
    super.initState();
    for (final c in widget.deck.cards) {
      c.mastered = false;
    }
    _queue = List.of(widget.deck.cards);
    _total = _queue.length;
  }

  void _maybeReportCompletion() {
    if (_queue.isEmpty && !_reported) {
      _reported = true;
      widget.onSessionComplete();
    }
  }

  void _gotIt() {
    if (_queue.isEmpty) return;
    setState(() {
      final card = _queue.removeAt(0);
      card.mastered = true;
      _flipped = false;
    });
    _maybeReportCompletion();
  }

  void _reviewAgain() {
    if (_queue.isEmpty) return;
    setState(() {
      final card = _queue.removeAt(0);
      card.mastered = false;
      _queue.add(card);
      _flipped = false;
    });
  }

  void _restart() {
    setState(() {
      for (final c in widget.deck.cards) {
        c.mastered = false;
      }
      _queue = List.of(widget.deck.cards);
      _flipped = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final masteredCount = _total - _queue.length;
    final progress = _total == 0 ? 0.0 : masteredCount / _total;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        backgroundColor: AppColors.cream,
        elevation: 0,
        foregroundColor: AppColors.ink,
        title: Text(widget.deck.title, style: AppTheme.display(size: 18)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _ProgressBar(progress: progress, label: '$masteredCount / $_total mastered'),
              const SizedBox(height: 24),
              Expanded(
                child: Center(
                  child: _queue.isEmpty
                      ? _CompletionCard(onRestart: _restart)
                      : GestureDetector(
                          onTap: () => setState(() => _flipped = !_flipped),
                          child: SizedBox(
                            width: 300,
                            height: 340,
                            child: FlipCard(
                              flipped: _flipped,
                              front: _StudyCardFace(
                                text: _queue.first.question,
                                label: 'QUESTION · tap to flip',
                                color: AppColors.peri,
                              ),
                              back: _StudyCardFace(
                                text: _queue.first.answer,
                                label: 'ANSWER · tap to flip back',
                                color: AppColors.peach,
                                textColor: AppColors.ink,
                              ),
                            ),
                          ),
                        ),
                ),
              ),
              if (_queue.isNotEmpty) ...[
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    RetroButton(
                      label: 'Review again',
                      icon: Icons.replay_rounded,
                      color: AppColors.offwhite,
                      textColor: AppColors.ink,
                      onTap: _reviewAgain,
                    ),
                    RetroButton(
                      label: 'Got it',
                      icon: Icons.check_rounded,
                      color: AppColors.blue,
                      onTap: _gotIt,
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class _StudyCardFace extends StatelessWidget {
  final String text;
  final String label;
  final Color color;
  final Color textColor;

  const _StudyCardFace({
    required this.text,
    required this.label,
    required this.color,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 340,
      padding: const EdgeInsets.all(24),
      decoration: retroDecoration(color: color, radius: 26),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            textAlign: TextAlign.center,
            style: AppTheme.display(size: 22, color: textColor),
          ),
          const SizedBox(height: 18),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTheme.body(size: 11, color: textColor.withOpacity(0.75)),
          ),
        ],
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final double progress;
  final String label;
  const _ProgressBar({required this.progress, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 16,
          decoration: BoxDecoration(
            color: AppColors.offwhite,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.ink, width: 2.5),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: progress.clamp(0.0, 1.0),
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppColors.peri, AppColors.coral]),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: AppTheme.body(size: 12, weight: FontWeight.w600)),
      ],
    );
  }
}

class _CompletionCard extends StatelessWidget {
  final VoidCallback onRestart;
  const _CompletionCard({required this.onRestart});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(28),
      decoration: retroDecoration(color: Colors.white, radius: 26),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.coral,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 32),
          ),
          const SizedBox(height: 16),
          Text('Deck mastered!', style: AppTheme.display(size: 20), textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(
            'Every card in this deck got a "got it."',
            style: AppTheme.body(size: 13, color: Colors.grey[600]!),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 18),
          RetroButton(label: 'Study again', icon: Icons.refresh_rounded, onTap: onRestart),
        ],
      ),
    );
  }
}
