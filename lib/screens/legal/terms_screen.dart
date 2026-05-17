import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  static const _sections = [
    ('1. Service', 'RE-EAT connects users with surplus food from partner businesses. Listings and availability may vary daily.'),
    ('2. Reservations', 'Reservations are binding within the pickup window. Cancel before pickup when possible.'),
    ('3. Payments', 'This demo uses simulated payments only. No real charges are processed.'),
    ('4. Food quality', 'Surprise bag contents vary. Partners follow local food safety guidelines.'),
    ('5. Liability', 'RE-EAT MVP is for educational and demonstration purposes.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Terms of Service')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Last updated: May 2026', style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
          const SizedBox(height: 20),
          ..._sections.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.$1, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(s.$2, style: const TextStyle(height: 1.5, color: AppColors.textMuted)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
