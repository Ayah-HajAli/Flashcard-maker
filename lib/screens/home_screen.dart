import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/deck.dart';
import '../models/flashcard.dart';
import '../theme/app_theme.dart';
import '../widgets/retro_widgets.dart';
import 'deck_editor_screen.dart';
import 'study_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _uuid = const Uuid();
  late List<Deck> decks;

  int streak = 0;
  DateTime? _lastStudyDate;

  @override
  void initState() {
    super.initState();
    decks = [
      Deck(
        id: _uuid.v4(),
        title: 'Flutter Basics',
        topic: DeckTopic.code,
        style: DeckStyle.periwinkle,
        cards: [
          Flashcard(
            id: _uuid.v4(),
            question: 'What rebuilds a StatefulWidget\'s UI?',
            answer: 'Calling setState() inside its State object.',
          ),
          Flashcard(
            id: _uuid.v4(),
            question: 'What does hot reload do?',
            answer: 'Injects updated code into the running app while keeping state.',
          ),
          Flashcard(
            id: _uuid.v4(),
            question: 'What\'s the base class for most UI elements?',
            answer: 'Widget.',
          ),
        ],
      ),
      Deck(
        id: _uuid.v4(),
        title: 'World Capitals',
        topic: DeckTopic.geography,
        style: DeckStyle.olive,
        cards: [
          Flashcard(id: _uuid.v4(), question: 'France', answer: 'Paris'),
          Flashcard(id: _uuid.v4(), question: 'Japan', answer: 'Tokyo'),
          Flashcard(id: _uuid.v4(), question: 'Egypt', answer: 'Cairo'),
          Flashcard(id: _uuid.v4(), question: 'Canada', answer: 'Ottawa'),
        ],
      ),
    ];
  }

  Color _styleColor(DeckStyle style) {
    switch (style) {
      case DeckStyle.periwinkle:
        return AppColors.peri;
      case DeckStyle.olive:
        return AppColors.olive;
      case DeckStyle.blue:
        return AppColors.blue;
    }
  }

  int get _totalMastered => decks.fold(0, (sum, d) => sum + d.masteredCount);
  int get _totalCards => decks.fold(0, (sum, d) => sum + d.cards.length);

  void _registerStudySession() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    setState(() {
      if (_lastStudyDate == null) {
        streak = 1;
      } else {
        final diff = today.difference(_lastStudyDate!).inDays;
        if (diff == 0) {
          // already counted today
        } else if (diff == 1) {
          streak += 1;
        } else {
          streak = 1;
        }
      }
      _lastStudyDate = today;
    });
  }

  Future<void> _addDeck() async {
    final titleController = TextEditingController();
    DeckTopic selectedTopic = DeckTopic.general;

    final created = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: AppColors.cream,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: AppColors.ink, width: 3),
          ),
          title: Text('New deck', style: AppTheme.display(size: 20)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Deck title'),
                autofocus: true,
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Topic', style: AppTheme.body(size: 12, weight: FontWeight.w600)),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: DeckTopic.values.map((topic) {
                  final selected = topic == selectedTopic;
                  return GestureDetector(
                    onTap: () => setDialogState(() => selectedTopic = topic),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.peri : Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.ink, width: 2.5),
                      ),
                      child: Icon(
                        topic.icon,
                        size: 20,
                        color: selected ? Colors.white : AppColors.ink,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );

    if (created == true && titleController.text.trim().isNotEmpty) {
      setState(() {
        decks.add(Deck(
          id: _uuid.v4(),
          title: titleController.text.trim(),
          topic: selectedTopic,
          style: DeckStyle.values[decks.length % DeckStyle.values.length],
          cards: [],
        ));
      });
    }
  }

  void _deleteDeck(Deck deck) {
    setState(() => decks.remove(deck));
  }

  Future<void> _openStudy(Deck deck) async {
    if (deck.cards.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add some cards to this deck first.')),
      );
      return;
    }
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StudyScreen(deck: deck, onSessionComplete: _registerStudySession),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const RetroPillBadge(text: 'Flip Deck'),
                    const SizedBox(height: 14),
                    Text(
                      'Pick a deck, flip through it, and mark what actually stuck.',
                      style: AppTheme.body(size: 14, color: const Color(0xFF3A3A3A)),
                    ),
                    const SizedBox(height: 10),
                    const SquiggleDivider(width: 130, height: 20),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.style_rounded,
                            value: '${decks.length}',
                            label: 'Decks',
                            color: AppColors.peri,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.check_circle_rounded,
                            value: '$_totalMastered/$_totalCards',
                            label: 'Mastered',
                            color: AppColors.olive,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.local_fire_department_rounded,
                            value: '$streak',
                            label: 'Day streak',
                            color: AppColors.coral,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Text('Your decks', style: AppTheme.display(size: 17)),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final deck = decks[index];
                    final color = _styleColor(deck.style);
                    final progress = deck.cards.isEmpty
                        ? 0.0
                        : deck.masteredCount / deck.cards.length;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: GestureDetector(
                        onTap: () => _openStudy(deck),
                        child: Container(
                          padding: const EdgeInsets.all(18),
                          decoration: retroDecoration(color: Colors.white),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 50,
                                    height: 50,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: color,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: AppColors.ink, width: 3),
                                    ),
                                    child: Icon(deck.topic.icon, color: Colors.white, size: 22),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(deck.title, style: AppTheme.display(size: 16)),
                                        const SizedBox(height: 3),
                                        Text(
                                          '${deck.cards.length} cards · ${deck.topic.label}',
                                          style: AppTheme.body(size: 12, color: Colors.grey[600]!),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.edit_outlined, color: AppColors.ink),
                                    onPressed: () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => DeckEditorScreen(deck: deck),
                                        ),
                                      );
                                      setState(() {});
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline, color: AppColors.coral),
                                    onPressed: () => _deleteDeck(deck),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Container(
                                height: 10,
                                decoration: BoxDecoration(
                                  color: AppColors.offwhite,
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(color: AppColors.ink, width: 2),
                                ),
                                child: FractionallySizedBox(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: progress.clamp(0.0, 1.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: color,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: decks.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: RetroButton(label: 'New deck', icon: Icons.add_rounded, onTap: _addDeck),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: retroDecoration(color: color, radius: 16, shadowOffset: const Offset(4, 4)),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(height: 6),
          Text(value, style: AppTheme.display(size: 16, color: Colors.white)),
          Text(label, style: AppTheme.body(size: 10, color: Colors.white.withOpacity(0.9))),
        ],
      ),
    );
  }
}
