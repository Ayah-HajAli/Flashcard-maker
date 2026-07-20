import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offwhite,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.7, end: 1.0),
              duration: const Duration(milliseconds: 650),
              curve: Curves.easeOutBack,
              builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
              child: Container(
                width: 92,
                height: 92,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.peri,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.ink, width: 4),
                  boxShadow: const [
                    BoxShadow(color: AppColors.ink, offset: Offset(6, 6), blurRadius: 0),
                  ],
                ),
                child: const Icon(Icons.style_rounded, color: Colors.white, size: 42),
              ),
            ),
            const SizedBox(height: 22),
            Text('Flip Deck', style: AppTheme.display(size: 32)),
            const SizedBox(height: 8),
            Text(
              'Learn it. Flip it. Keep it.',
              style: AppTheme.body(size: 13, color: Colors.grey[600]!),
            ),
          ],
        ),
      ),
    );
  }
}
