import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  int? _expanded;

  static const _faqs = [
    ('What is a surprise bag?', 'A mystery box of surplus food at a discounted price. Contents vary daily.'),
    ('How do I pick up?', 'Reserve in-app, go to the restaurant at the listed time, and show your order.'),
    ('Can I cancel?', 'Yes, before pickup window starts — go to Orders and cancel (demo: mark complete).'),
    ('Is payment real?', 'No. This MVP uses simulated checkout for presentations only.'),
    ('How do businesses join?', 'Open Profile → Business Dashboard to add and manage listings.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help & Support')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Need help?', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('We\'re here 24/7 for demo support', style: TextStyle(color: Colors.white70)),
                SizedBox(height: 16),
                Row(
                  children: [
                    Icon(Icons.chat_bubble_outline, color: Colors.white),
                    SizedBox(width: 8),
                    Text('support@reeat.app', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('FAQ', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...List.generate(_faqs.length, (i) {
            final (q, a) = _faqs[i];
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              child: ExpansionTile(
                title: Text(q, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                initiallyExpanded: _expanded == i,
                onExpansionChanged: (open) => setState(() => _expanded = open ? i : null),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(a, style: const TextStyle(color: AppColors.textMuted, height: 1.4)),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
