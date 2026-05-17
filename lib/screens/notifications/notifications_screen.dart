import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../utils/extensions.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final _items = [
    _Notif('🎉', 'New offer nearby!', 'Green Leaf Bakery — 68% off surprise box', '2m ago', true),
    _Notif('📦', 'Pickup reminder', "Your Chef's Lunch order is ready at 2 PM", '1h ago', true),
    _Notif('🌿', 'Impact milestone', 'You rescued 47 meals — keep it up!', '3h ago', false),
    _Notif('💚', 'Weekend deals', '12 new rescue bags in your area', 'Yesterday', false),
  ];

  void _markAllRead() {
    setState(() {
      for (var i = 0; i < _items.length; i++) {
        _items[i] = _items[i].copyWith(unread: false);
      }
    });
    context.showSnack('All notifications marked as read');
  }

  @override
  Widget build(BuildContext context) {
    final unread = _items.where((n) => n.unread).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (unread > 0)
            TextButton(onPressed: _markAllRead, child: const Text('Mark all read')),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final n = _items[index];
          return Dismissible(
            key: ValueKey('${n.title}_$index'),
            direction: DismissDirection.endToStart,
            onDismissed: (_) {
              setState(() => _items.removeAt(index));
              context.showSnack('Notification dismissed');
            },
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.delete_outline, color: AppColors.error),
            ),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(16),
                border: n.unread ? Border.all(color: AppColors.primary.withValues(alpha: 0.3)) : null,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(n.emoji, style: const TextStyle(fontSize: 28)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(n.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(n.body, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
                        const SizedBox(height: 6),
                        Text(n.time, style: const TextStyle(color: AppColors.primary, fontSize: 11)),
                      ],
                    ),
                  ),
                  if (n.unread)
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                    ),
                ],
              ),
            ),
          ).animate().fadeIn(delay: (index * 80).ms).slideX(begin: 0.05, end: 0);
        },
      ),
    );
  }
}

class _Notif {
  const _Notif(this.emoji, this.title, this.body, this.time, this.unread);

  final String emoji;
  final String title;
  final String body;
  final String time;
  final bool unread;

  _Notif copyWith({bool? unread}) => _Notif(emoji, title, body, time, unread ?? this.unread);
}
