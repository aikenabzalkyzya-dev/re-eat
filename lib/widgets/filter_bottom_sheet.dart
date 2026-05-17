import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../models/food_sort.dart';
import '../providers/app_provider.dart';
import 'primary_button.dart';

class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const FilterBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();

    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, 12, 24, MediaQuery.paddingOf(context).bottom + 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Filters & Sort', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 20),
            Text('Sort by', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: FoodSort.values.map((sort) {
                final selected = app.foodSort == sort;
                return FilterChip(
                  label: Text(sort.label),
                  selected: selected,
                  onSelected: (_) => app.setFoodSort(sort),
                  selectedColor: AppColors.primary.withValues(alpha: 0.2),
                  checkmarkColor: AppColors.primary,
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            Text('Max distance: ${app.maxDistanceKm.toStringAsFixed(1)} km'),
            Slider(
              value: app.maxDistanceKm,
              min: 0.5,
              max: 5,
              divisions: 9,
              activeColor: AppColors.primary,
              label: '${app.maxDistanceKm.toStringAsFixed(1)} km',
              onChanged: app.setMaxDistance,
            ),
            Text('Min discount: ${app.minDiscountPercent}%'),
            Slider(
              value: app.minDiscountPercent.toDouble(),
              min: 0,
              max: 70,
              divisions: 7,
              activeColor: AppColors.primary,
              label: '${app.minDiscountPercent}%',
              onChanged: (v) => app.setMinDiscount(v.round()),
            ),
            const SizedBox(height: 8),
            PrimaryButton(
              label: 'Apply Filters',
              onPressed: () => Navigator.pop(context),
            ),
            TextButton(
              onPressed: () {
                app.resetFilters();
                Navigator.pop(context);
              },
              child: const Text('Reset all'),
            ),
          ],
        ),
      ),
    );
  }
}
