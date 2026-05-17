import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../models/order_model.dart';
import '../../providers/app_provider.dart';
import '../../widgets/confetti_overlay.dart';
import '../../widgets/pickup_qr_card.dart';
import '../../widgets/primary_button.dart';

class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({super.key, this.orderIds});

  final List<String>? orderIds;

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final ids = orderIds ?? [];
    OrderModel? primaryOrder;
    if (ids.isNotEmpty) {
      for (final o in app.orders) {
        if (o.id == ids.first) {
          primaryOrder = o;
          break;
        }
      }
    } else if (app.activeOrders.isNotEmpty) {
      primaryOrder = app.activeOrders.first;
    }

    return ConfettiOverlay(
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                SizedBox(
                  height: 160,
                  child: Lottie.asset(
                    'assets/lottie/success.json',
                    repeat: false,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => Container(
                      width: 100,
                      height: 100,
                      decoration: const BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check_rounded, color: Colors.white, size: 56),
                    ),
                  ),
                ).animate().scale(begin: const Offset(0.5, 0.5), duration: 600.ms, curve: Curves.elasticOut),
                const SizedBox(height: 16),
                Text(
                  'Reservation Confirmed! 🎉',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ).animate().fadeIn(delay: 200.ms),
                const SizedBox(height: 8),
                Text(
                  'Your surprise bag is reserved. Show your QR code at pickup.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textMuted,
                        height: 1.5,
                      ),
                ).animate().fadeIn(delay: 350.ms),
                if (primaryOrder != null) ...[
                  const SizedBox(height: 28),
                  PickupQrCard(
                    pickupCode: primaryOrder.pickupCode,
                    restaurantName: primaryOrder.restaurantName,
                    subtitle: primaryOrder.pickupTime,
                  ),
                ],
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.eco, color: AppColors.primary, size: 32),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Planet hero!', style: TextStyle(fontWeight: FontWeight.bold)),
                            Text(
                              '~${(ids.length * 0.6).toStringAsFixed(1)} kg CO₂ saved',
                              style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 500.ms),
                const SizedBox(height: 32),
                PrimaryButton(
                  label: 'View Orders',
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.main,
                    (_) => false,
                  ),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.main,
                    (_) => false,
                  ),
                  child: const Text('Back to Home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
