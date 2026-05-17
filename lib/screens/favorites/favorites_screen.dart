import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/transitions/page_transitions.dart';
import '../../providers/app_provider.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/food_card.dart';
import '../food/food_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<AppProvider>().favoriteFoods;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        centerTitle: true,
      ),
      body: favorites.isEmpty
          ? EmptyState(
              emoji: '💚',
              title: 'No favorites yet',
              subtitle: 'Tap the heart on meals you love to save them here',
              actionLabel: 'Browse offers',
              onAction: () {},
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final food = favorites[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: SizedBox(
                    height: 280,
                    child: FoodCard(
                      food: food,
                      heroTag: 'fav_${food.id}',
                      onTap: () => Navigator.push(
                        context,
                        PageTransitions.slideRight(FoodDetailsScreen(foodId: food.id)),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
