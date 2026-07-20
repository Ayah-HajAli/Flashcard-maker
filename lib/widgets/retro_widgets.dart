import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

BoxDecoration retroDecoration({
  Color color = Colors.white,
  double radius = 20,
  double borderWidth = 3,
  Offset shadowOffset = const Offset(6, 6),
}) {
  return BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: AppColors.ink, width: borderWidth),
    boxShadow: [
      BoxShadow(
        color: AppColors.ink,
        offset: shadowOffset,
        blurRadius: 0,
      ),
    ],
  );
}

class RetroPillBadge extends StatelessWidget {
  final String text;
  final Color background;
  final Color textColor;

  const RetroPillBadge({
    super.key,
    required this.text,
    this.background = AppColors.peri,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.ink, width: 3),
        boxShadow: const [
          BoxShadow(color: AppColors.ink, offset: Offset(4, 4), blurRadius: 0),
        ],
      ),
      child: Text(text, style: AppTheme.display(size: 16, color: textColor)),
    );
  }
}

/// Small rotated sticker-style accent, echoing the speech-bubble tag
/// in the reference design (e.g. "let's get creative").
class StickerBadge extends StatelessWidget {
  final String text;
  final Color color;
  final double angle;

  const StickerBadge({
    super.key,
    required this.text,
    this.color = AppColors.peach,
    this.angle = -0.12,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angle,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.ink, width: 2.5),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: AppTheme.display(size: 11, color: AppColors.ink),
        ),
      ),
    );
  }
}

class RetroButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final Color color;
  final Color textColor;
  final IconData? icon;

  const RetroButton({
    super.key,
    required this.label,
    required this.onTap,
    this.color = AppColors.coral,
    this.textColor = Colors.white,
    this.icon,
  });

  @override
  State<RetroButton> createState() => _RetroButtonState();
}

class _RetroButtonState extends State<RetroButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 90),
        transform: _pressed
            ? Matrix4.translationValues(3, 3, 0)
            : Matrix4.identity(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppColors.ink, width: 3),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink,
              offset: _pressed ? const Offset(1, 1) : const Offset(5, 5),
              blurRadius: 0,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.icon != null) ...[
              Icon(widget.icon, size: 18, color: widget.textColor),
              const SizedBox(width: 8),
            ],
            Text(
              widget.label,
              style: AppTheme.display(size: 15, color: widget.textColor),
            ),
          ],
        ),
      ),
    );
  }
}

class SquigglePainter extends CustomPainter {
  final Color color;
  SquigglePainter({this.color = AppColors.coral});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(0, size.height * 0.5);
    path.cubicTo(
      size.width * 0.15, 0,
      size.width * 0.3, size.height,
      size.width * 0.5, size.height * 0.5,
    );
    path.cubicTo(
      size.width * 0.7, 0,
      size.width * 0.85, size.height,
      size.width, size.height * 0.5,
    );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SquiggleDivider extends StatelessWidget {
  final double width;
  final double height;
  const SquiggleDivider({super.key, this.width = 120, this.height = 24});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(painter: SquigglePainter()),
    );
  }
}

/// Checkerboard pattern used as an onboarding-page background accent,
/// matching the "Quotes of the Day" screen in the reference design.
class CheckerPainter extends CustomPainter {
  final Color colorA;
  final Color colorB;
  final double cell;

  CheckerPainter({
    this.colorA = AppColors.blue,
    this.colorB = AppColors.coral,
    this.cell = 30,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paintA = Paint()..color = colorA;
    final paintB = Paint()..color = colorB;
    final cols = (size.width / cell).ceil() + 1;
    final rows = (size.height / cell).ceil() + 1;
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final isA = (r + c) % 2 == 0;
        final rect = Rect.fromLTWH(c * cell, r * cell, cell, cell);
        canvas.drawRect(rect, isA ? paintA : paintB);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CheckerBackground extends StatelessWidget {
  const CheckerBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: CustomPaint(painter: CheckerPainter()),
    );
  }
}
