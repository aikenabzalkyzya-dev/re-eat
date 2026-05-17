import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/app_provider.dart';
import '../../services/dummy_data.dart';
import '../../utils/formatters.dart';
import '../../widgets/map_preview_card.dart';

class ExploreMapScreen extends StatelessWidget {
  const ExploreMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final foods = context.watch<AppProvider>().filteredFoods;

    return Scaffold(
      appBar: AppBar(title: const Text('Explore Nearby')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const MapPreviewCard(),
          const SizedBox(height: 24),
          Text(
            'Partners on map',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          ...foods.take(6).toList().asMap().entries.map((entry) {
            final index = entry.key;
            final food = entry.value;
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                vertical: 4,
                horizontal: 4,
              ),
              leading: CircleAvatar(
                backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                child: Text(
                  food.restaurantName[0],
                  style: const TextStyle(color: AppColors.primary),
                ),
              ),
              title: Text(
                food.restaurantName,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                '${Formatters.distance(food.distanceKm)} · ${food.name}',
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  Formatters.currency(food.discountedPrice),
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              onTap: () {
                final rest = DummyData.restaurantForFood(food);
                Navigator.pushNamed(
                  context,
                  AppRoutes.restaurantDetail,
                  arguments: rest.id,
                );
              },
            ).animate().fadeIn(delay: (index * 60).ms);
          }),
        ],
      ),
    );
  }
}
