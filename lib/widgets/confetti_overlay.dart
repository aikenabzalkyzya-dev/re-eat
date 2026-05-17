import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

/// Wraps [child] and plays confetti from the top when [play] is true.
class ConfettiOverlay extends StatefulWidget {
  const ConfettiOverlay({
    super.key,
    required this.child,
    this.play = true,
  });

  final Widget child;
  final bool play;

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay> {
  late ConfettiController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ConfettiController(duration: const Duration(seconds: 3));
    if (widget.play) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _controller.play();
        Future<void>.delayed(const Duration(milliseconds: 400), _controller.play);
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,
        Align(
          alignment: Alignment.topCenter,
          child: ConfettiWidget(
            confettiController: _controller,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            numberOfParticles: 28,
            maxBlastForce: 28,
            minBlastForce: 12,
            gravity: 0.15,
            colors: const [
              AppColors.primary,
              AppColors.primaryDark,
              AppColors.accent,
              AppColors.warning,
              Colors.white,
            ],
          ),
        ),
        Align(
          alignment: Alignment.center,
          child: ConfettiWidget(
            confettiController: _controller,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            numberOfParticles: 16,
            maxBlastForce: 18,
            emissionFrequency: 0.02,
            colors: const [
              AppColors.primary,
              Color(0xFF10B981),
              Color(0xFF34D399),
            ],
          ),
        ),
      ],
    );
  }
}
