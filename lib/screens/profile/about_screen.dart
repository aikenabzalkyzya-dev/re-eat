import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/reeat_logo.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About RE-EAT')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const ReEatLogo(size: 90)
                .animate()
                .scale(begin: const Offset(0.8, 0.8), curve: Curves.elasticOut),
            const SizedBox(height: 8),
            Text(AppConstants.tagline, style: const TextStyle(color: AppColors.textMuted)),
            const SizedBox(height: 32),
            _Card(
              icon: Icons.eco,
              title: 'Our Mission',
              body:
                  'RE-EAT connects hungry people with surplus food from local businesses — reducing waste, saving money, and protecting the planet.',
            ),
            _Card(
              icon: Icons.people,
              title: 'Built for Demo Day',
              body:
                  'This MVP showcases premium UI, local state management, and a complete food-rescue user journey for startups and university presentations.',
            ),
            _Card(
              icon: Icons.favorite,
              title: 'Inspired By',
              body: 'Too Good To Go · Uber Eats · Airbnb — reimagined for eco-conscious Gen Z.',
            ),
            const SizedBox(height: 24),
            Text('Version 1.0.0', style: TextStyle(color: AppColors.textMuted)),
            Text('© 2026 RE-EAT', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.icon, required this.title, required this.body});

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 6),
          Text(body, style: const TextStyle(color: AppColors.textMuted, height: 1.5)),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.05, end: 0);
  }
}
