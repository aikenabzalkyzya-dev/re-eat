import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Subtle floating leaf/eco particles for splash & hero backgrounds.
class EcoParticlesBackground extends StatefulWidget {
  const EcoParticlesBackground({super.key, this.particleCount = 18});

  final int particleCount;

  @override
  State<EcoParticlesBackground> createState() => _EcoParticlesBackgroundState();
}

class _EcoParticlesBackgroundState extends State<EcoParticlesBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<_Particle> _particles;

  @override
  void initState() {
    super.initState();
    final random = math.Random(42);
    _particles = List.generate(
      widget.particleCount,
      (_) => _Particle(
        x: random.nextDouble(),
        y: random.nextDouble(),
        size: 8 + random.nextDouble() * 14,
        speed: 0.2 + random.nextDouble() * 0.5,
        emoji: ['🌿', '🍃', '♻️', '💚'][random.nextInt(4)],
      ),
    );
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _ParticlesPainter(_particles, _controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class _Particle {
  _Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.emoji,
  });

  final double x;
  final double y;
  final double size;
  final double speed;
  final String emoji;
}

class _ParticlesPainter extends CustomPainter {
  _ParticlesPainter(this.particles, this.t);

  final List<_Particle> particles;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final dy = (p.y + t * p.speed) % 1.2 - 0.1;
      final dx = p.x + math.sin(t * math.pi * 2 * p.speed) * 0.03;
      final opacity = (0.15 + math.sin(t * math.pi * 2 + p.x * 10) * 0.1).clamp(0.08, 0.35);

      final textPainter = TextPainter(
        text: TextSpan(
          text: p.emoji,
          style: TextStyle(fontSize: p.size, color: Colors.white.withValues(alpha: opacity)),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      textPainter.paint(
        canvas,
        Offset(dx * size.width, dy * size.height),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlesPainter oldDelegate) => oldDelegate.t != t;
}
