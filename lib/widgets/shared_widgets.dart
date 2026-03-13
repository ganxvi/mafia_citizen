import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// ─── Textured Background ────────────────────────────────────────────────────

class MafiaBackground extends StatelessWidget {
  final Widget child;
  const MafiaBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.bgDarkRed,
      ),
      child: CustomPaint(
        painter: GridPatternPainter(),
        child: child,
      ),
    );
  }
}

class GridPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x15000000)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;

    const spacing = 28.0;

    // Vertical lines
    for (double x = 0; x <= size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    // Horizontal lines
    for (double y = 0; y <= size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    // Dot accents at intersections
    final dotPaint = Paint()
      ..color = const Color(0x20C8A46B)
      ..style = PaintingStyle.fill;
    for (double x = 0; x <= size.width; x += spacing) {
      for (double y = 0; y <= size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.2, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ─── Gold Button ────────────────────────────────────────────────────────────

class GoldButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final double? width;
  final double height;
  final double fontSize;
  final IconData? icon;

  const GoldButton({
    super.key,
    required this.label,
    required this.onTap,
    this.width,
    this.height = 60,
    this.fontSize = 18,
    this.icon,
  });

  @override
  State<GoldButton> createState() => _GoldButtonState();
}

class _GoldButtonState extends State<GoldButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Container(
          width: widget.width ?? double.infinity,
          height: widget.height,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppTheme.goldLight, AppTheme.gold, AppTheme.goldDark],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: AppTheme.gold.withOpacity(0.4),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
            border: Border.all(
              color: AppTheme.goldLight.withOpacity(0.6),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, color: AppTheme.darkRed, size: 20),
                const SizedBox(width: 8),
              ],
              Text(
                widget.label,
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: widget.fontSize,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.darkRed,
                  letterSpacing: 2.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Beige Card ─────────────────────────────────────────────────────────────

class BeigeCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final double? width;
  final double? height;
  final Color? color;
  final double borderRadius;

  const BeigeCard({
    super.key,
    required this.child,
    this.padding,
    this.width,
    this.height,
    this.color,
    this.borderRadius = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding ?? const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color ?? AppTheme.cardBeige,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: AppTheme.gold.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 0),
          ),
        ],
        border: Border.all(
          color: AppTheme.gold.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: child,
    );
  }
}

// ─── Gold Divider ───────────────────────────────────────────────────────────

class GoldDivider extends StatelessWidget {
  const GoldDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, AppTheme.gold.withOpacity(0.6)],
              ),
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          child: const Text(
            '✦',
            style: TextStyle(color: AppTheme.gold, fontSize: 12),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.gold.withOpacity(0.6), Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Section Title ──────────────────────────────────────────────────────────

class SectionTitle extends StatelessWidget {
  final String text;
  final Color color;
  final double fontSize;

  const SectionTitle({
    super.key,
    required this.text,
    this.color = AppTheme.gold,
    this.fontSize = 28,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontFamily: 'Georgia',
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        color: color,
        letterSpacing: 3,
        shadows: [
          Shadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
    );
  }
}

// ─── Mafia Logo Widget ──────────────────────────────────────────────────────

class MafiaLogo extends StatelessWidget {
  final double size;
  const MafiaLogo({super.key, this.size = 120});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer glow ring
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.gold.withOpacity(0.3),
                  blurRadius: 24,
                  spreadRadius: 4,
                ),
              ],
            ),
          ),
          // Background circle
          Container(
            width: size * 0.92,
            height: size * 0.92,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                colors: [Color(0xFF3A0A0A), Color(0xFF1A0505)],
              ),
              border: Border.all(color: AppTheme.gold, width: 2),
            ),
          ),
          // Emoji character (chibi mafia boss representation)
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '🎩',
                style: TextStyle(fontSize: size * 0.22),
              ),
              Text(
                '🕵️',
                style: TextStyle(fontSize: size * 0.28),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('🐶', style: TextStyle(fontSize: size * 0.14)),
                  Text('🔫', style: TextStyle(fontSize: size * 0.12)),
                  Text('🐱', style: TextStyle(fontSize: size * 0.14)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Back Button ────────────────────────────────────────────────────────────

class MafiaBackButton extends StatelessWidget {
  const MafiaBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.gold.withOpacity(0.4), width: 1),
        ),
        child: const Icon(
          Icons.arrow_back_ios_new,
          color: AppTheme.gold,
          size: 18,
        ),
      ),
    );
  }
}