import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../providers/app_provider.dart';
import '../../services/dummy_data.dart';
import '../../utils/extensions.dart';
import '../../utils/formatters.dart';
import '../../core/routes/app_routes.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/filter_bottom_sheet.dart';
import '../../widgets/map_preview_card.dart';
import '../../widgets/promo_banner.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/featured_food_card.dart';
import '../../widgets/food_card.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/home_shimmer.dart';
import '../../widgets/search_bar_widget.dart';
import '../../widgets/stat_card.dart';
import '../food/food_details_screen.dart';
import '../notifications/notifications_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _simulateLoad();
  }

  Future<void> _simulateLoad() async {
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _onRefresh() async {
    setState(() => _loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (mounted) setState(() => _loading = false);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openFood(BuildContext context, String foodId) {
    Navigator.push(
      context,
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => FoodDetailsScreen(foodId: foodId),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final user = app.user;
    final stats = DummyData.rescueStats;
    final foods = app.filteredFoods;
    final featured = DummyData.foodItems.take(4).toList();

    if (_loading) {
      return const Scaffold(body: SafeArea(child: HomeShimmer()));
    }

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: _onRefresh,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Hello, ${user.name.split(' ').first} 👋',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineMedium,
                                ).animate().fadeIn().slideX(
                                  begin: -0.05,
                                  end: 0,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Rescue food near you today',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(color: AppColors.textMuted),
                                ),
                              ],
                            ),
                          ),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => const NotificationsScreen(),
                                ),
                              ),
                              borderRadius: BorderRadius.circular(14),
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  gradient: AppColors.primaryGradient,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Badge(
                                  smallSize: 8,
                                  child: const Icon(
                                    Icons.notifications_outlined,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ).animate().fadeIn(delay: 200.ms).scale(),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 16,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Downtown · ${Formatters.distance(0.8)}',
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textMuted,
                            ),
                          ),
                          const Spacer(),
                          TextButton.icon(
                            onPressed: () => FilterBottomSheet.show(context),
                            icon: const Icon(Icons.tune, size: 18),
                            label: const Text('Filters'),
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.primary,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SearchBarWidget(
                        controller: _searchController,
                        onChanged: app.setSearchQuery,
                      ),
                      const SizedBox(height: 16),
                      PromoBanner(
                        onTap: () => context.showSnack(
                          'Promo REEAT10 — use at checkout',
                        ),
                      ),
                      const SizedBox(height: 16),
                      MapPreviewCard(
                        onTap: () =>
                            Navigator.pushNamed(context, AppRoutes.exploreMap),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 44,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: DummyData.categories.length,
                          itemBuilder: (context, index) {
                            final cat = DummyData.categories[index];
                            return CategoryChip(
                              category: cat,
                              isSelected: app.selectedCategoryId == cat.id,
                              onTap: () => app.setCategory(cat.id),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Featured Deals',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          TextButton(
                            onPressed: () => app.setCategory('all'),
                            child: const Text('See all'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 180,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: featured.length,
                          itemBuilder: (context, index) {
                            final food = featured[index];
                            return FeaturedFoodCard(
                              food: food,
                              onTap: () => _openFood(context, food.id),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Community Impact',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      GlassCard(
                        child: Row(
                          children: [
                            Expanded(
                              child: _ImpactItem(
                                icon: Icons.restaurant,
                                value: '${stats.mealsRescuedToday}',
                                label: 'Meals today',
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 40,
                              color: Colors.grey.shade300,
                            ),
                            Expanded(
                              child: _ImpactItem(
                                icon: Icons.eco,
                                value:
                                    '${stats.co2SavedKg.toStringAsFixed(0)}kg',
                                label: 'CO₂ saved',
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 40,
                              color: Colors.grey.shade300,
                            ),
                            Expanded(
                              child: _ImpactItem(
                                icon: Icons.store,
                                value: '${stats.partnerCount}',
                                label: 'Partners',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: StatCard(
                              icon: Icons.savings_outlined,
                              value: Formatters.currency(user.moneySaved),
                              label: 'You saved',
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: StatCard(
                              icon: Icons.lunch_dining,
                              value: '${user.mealsRescued}',
                              label: 'Meals rescued',
                              color: AppColors.accent,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Nearby Offers',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(
                            '${foods.length} available',
                            style: const TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
              if (foods.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyState(
                    emoji: '🔍',
                    title: 'No offers found',
                    subtitle: 'Try a different search or category',
                    actionLabel: 'Clear filters',
                    onAction: () {
                      _searchController.clear();
                      app.setSearchQuery('');
                      app.setCategory('all');
                    },
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 0.72,
                        ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final food = foods[index];
                      return AnimationConfiguration.staggeredGrid(
                        position: index,
                        duration: const Duration(milliseconds: 400),
                        columnCount: 2,
                        child: ScaleAnimation(
                          child: FadeInAnimation(
                            child: FoodCard(
                              food: food,
                              heroTag: 'food_${food.id}',
                              onTap: () => _openFood(context, food.id),
                            ),
                          ),
                        ),
                      );
                    }, childCount: foods.length),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ImpactItem extends StatelessWidget {
  const _ImpactItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 22),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
        ),
      ],
    );
  }
}
