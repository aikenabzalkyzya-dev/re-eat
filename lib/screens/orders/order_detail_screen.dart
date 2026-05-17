import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../models/order_model.dart';
import '../../providers/app_provider.dart';
import '../../utils/extensions.dart';
import '../../utils/formatters.dart';
import '../../widgets/pickup_countdown.dart';
import '../../widgets/pickup_qr_card.dart';
import '../../widgets/primary_button.dart';
import '../profile/help_screen.dart';

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final order = app.orderById(orderId);
    if (order == null) {
      return Scaffold(appBar: AppBar(), body: const Center(child: Text('Order not found')));
    }

    final isActive = order.status == OrderStatus.active;
    final isCancelled = order.status == OrderStatus.cancelled;

    return Scaffold(
      appBar: AppBar(title: const Text('Order Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: CachedNetworkImage(
                imageUrl: order.imageUrl,
                height: 200,
                fit: BoxFit.cover,
              ),
            ).animate().fadeIn().scale(begin: const Offset(0.95, 0.95)),
            const SizedBox(height: 20),
            Text(order.foodName, style: Theme.of(context).textTheme.headlineMedium),
            GestureDetector(
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.restaurantDetail,
                arguments: order.restaurantId,
              ),
              child: Text(
                order.restaurantName,
                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 16),
            _StatusBanner(order: order),
            if (isActive) ...[
              const SizedBox(height: 16),
              const PickupCountdown(hoursRemaining: 2),
              const SizedBox(height: 16),
              PickupQrCard(
                pickupCode: order.pickupCode,
                restaurantName: order.restaurantName,
                subtitle: order.pickupTime,
              ),
            ],
            const SizedBox(height: 20),
            _DetailCard(icon: Icons.receipt_long, title: 'Order ID', value: order.pickupCode),
            _DetailCard(icon: Icons.schedule, title: 'Pickup', value: order.pickupTime),
            _DetailCard(icon: Icons.location_on, title: 'Address', value: order.pickupAddress),
            _DetailCard(icon: Icons.payments, title: 'Total paid', value: Formatters.currency(order.totalPrice)),
            _DetailCard(icon: Icons.shopping_bag, title: 'Quantity', value: '${order.quantity}'),
            const SizedBox(height: 24),
            if (isActive) ...[
              PrimaryButton(
                label: 'Mark as Picked Up',
                icon: Icons.check_circle_outline,
                onPressed: () {
                  app.completeOrder(order.id);
                  context.showSnack('Enjoy your rescue! 🌿');
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => _confirmCancel(context, app, order.id),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.error,
                  side: const BorderSide(color: AppColors.error),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Cancel Reservation'),
              ),
            ],
            if (isCancelled)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  'This reservation was cancelled.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.error),
                ),
              ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (_) => const HelpScreen()),
              ),
              icon: const Icon(Icons.support_agent),
              label: const Text('Help & Support'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmCancel(BuildContext context, AppProvider app, String orderId) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancel reservation?'),
        content: const Text('Your surprise bag will be released for others to rescue.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Keep')),
          FilledButton(
            onPressed: () {
              app.cancelOrder(orderId);
              Navigator.pop(ctx);
              context.showSnack('Reservation cancelled');
              Navigator.pop(context);
            },
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final (icon, color, title, subtitle) = switch (order.status) {
      OrderStatus.active => (
          Icons.hourglass_top_rounded,
          AppColors.primary,
          'Ready for pickup',
          'Show QR code at the restaurant',
        ),
      OrderStatus.completed => (
          Icons.check_circle_rounded,
          AppColors.accent,
          'Completed',
          Formatters.date(order.createdAt),
        ),
      OrderStatus.cancelled => (
          Icons.cancel_outlined,
          AppColors.error,
          'Cancelled',
          'This order is no longer active',
        ),
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  const _DetailCard({required this.icon, required this.title, required this.value});

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
