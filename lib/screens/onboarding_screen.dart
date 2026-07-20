import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/retro_widgets.dart';
import 'home_screen.dart';

class _OnboardPage {
  final Color background;
  final IconData icon;
  final String title;
  final String subtitle;
  final String stickerText;
  final bool checker;

  const _OnboardPage({
    required this.background,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.stickerText,
    this.checker = false,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  final _pages = const [
    _OnboardPage(
      background: AppColors.peri,
      icon: Icons.dashboard_customize_rounded,
      title: 'Build decks your way',
      subtitle:
          'Create a deck for anything — languages, exam prep, trivia — and fill it with your own cards.',
      stickerText: 'your\nrules',
    ),
    _OnboardPage(
      background: AppColors.olive,
      icon: Icons.crop_rotate_rounded,
      title: 'Flip to reveal the answer',
      subtitle:
          'Tap a card to flip it. No timers, no clutter — just the recall loop that actually works.',
      stickerText: 'tap\nit',
    ),
    _OnboardPage(
      background: AppColors.blue,
      icon: Icons.insights_rounded,
      title: 'Track what\'s sticking',
      subtitle:
          'Mark cards mastered, build a study streak, and watch real progress add up per deck.',
      stickerText: 'keep\ngoing',
      checker: true,
    ),
  ];

  void _finish() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _index == _pages.length - 1;

    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: _pages.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (context, i) {
              final page = _pages[i];
              return Container(
                color: page.background,
                child: Stack(
                  children: [
                    if (page.checker)
                      Positioned.fill(
                        child: Opacity(
                          opacity: 0.18,
                          child: CustomPaint(painter: CheckerPainter()),
                        ),
                      ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Stack(
                              clipBehavior: Clip.none,
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 150,
                                  height: 150,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: AppColors.ink, width: 4),
                                    boxShadow: const [
                                      BoxShadow(color: AppColors.ink, offset: Offset(7, 7), blurRadius: 0),
                                    ],
                                  ),
                                  child: Icon(page.icon, size: 62, color: AppColors.ink),
                                ),
                                Positioned(
                                  right: -14,
                                  top: -10,
                                  child: StickerBadge(text: page.stickerText),
                                ),
                              ],
                            ),
                            const SizedBox(height: 40),
                            Text(
                              page.title,
                              textAlign: TextAlign.center,
                              style: AppTheme.display(size: 26, color: Colors.white),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              page.subtitle,
                              textAlign: TextAlign.center,
                              style: AppTheme.body(size: 14, color: Colors.white.withOpacity(0.9)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          Positioned(
            top: 20,
            right: 20,
            child: SafeArea(
              child: TextButton(
                onPressed: _finish,
                child: Text('Skip', style: AppTheme.display(size: 14, color: Colors.white)),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 40,
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_pages.length, (i) {
                      final active = i == _index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: active ? 22 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(active ? 1 : 0.5),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 24),
                  RetroButton(
                    label: isLast ? 'Get started' : 'Next',
                    color: Colors.white,
                    textColor: AppColors.ink,
                    icon: isLast ? Icons.check_rounded : Icons.arrow_forward_rounded,
                    onTap: () {
                      if (isLast) {
                        _finish();
                      } else {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
