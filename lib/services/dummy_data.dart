import '../models/food_category.dart';
import '../models/food_item.dart';
import '../models/food_listing.dart';
import '../models/rescue_stats.dart';
import '../models/restaurant.dart';
import '../models/review.dart';
import '../models/user_profile.dart';

abstract final class DummyData {
  static const rescueStats = RescueStats(
    mealsRescuedToday: 1247,
    co2SavedKg: 892.5,
    partnerCount: 156,
    activeOffers: 342,
  );

  static const userProfile = UserProfile(
    id: 'user_1',
    name: 'Alex Rivera',
    email: 'alex@reeat.app',
    avatarUrl:
        'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200&h=200&fit=crop',
    isBusiness: true,
    mealsRescued: 47,
    moneySaved: 312.50,
    co2SavedKg: 28.4,
  );

  static final categories = <FoodCategory>[
    const FoodCategory(id: 'all', name: 'All', icon: '🍽️', color: 0xFF3AAE63),
    const FoodCategory(id: 'bakery', name: 'Bakery', icon: '🥐', color: 0xFFF59E0B),
    const FoodCategory(id: 'meals', name: 'Meals', icon: '🍱', color: 0xFFEF4444),
    const FoodCategory(id: 'produce', name: 'Produce', icon: '🥗', color: 0xFF10B981),
    const FoodCategory(id: 'cafe', name: 'Café', icon: '☕', color: 0xFF8B5CF6),
    const FoodCategory(id: 'sushi', name: 'Sushi', icon: '🍣', color: 0xFF3B82F6),
  ];

  static final foodItems = <FoodItem>[
    FoodItem(
      id: 'food_1',
      name: 'Surprise Bakery Box',
      description:
          'A delightful mix of fresh pastries, croissants, and artisan breads from today\'s batch. Perfect for breakfast or sharing with friends.',
      restaurantName: 'Green Leaf Bakery',
      imageUrl:
          'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=800&h=600&fit=crop',
      originalPrice: 24.99,
      discountedPrice: 7.99,
      discountPercent: 68,
      categoryId: 'bakery',
      pickupTime: 'Today, 6:00 PM - 8:00 PM',
      pickupAddress: '123 Eco Street, Downtown',
      distanceKm: 0.8,
      rating: 4.8,
      quantityLeft: 3,
      tags: ['Vegetarian', 'Fresh today'],
    ),
    FoodItem(
      id: 'food_2',
      name: 'Chef\'s Lunch Surprise',
      description:
          'Chef-curated surplus meals including mains, sides, and dessert. Contents vary daily based on what\'s rescued.',
      restaurantName: 'Urban Kitchen',
      imageUrl:
          'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800&h=600&fit=crop',
      originalPrice: 18.50,
      discountedPrice: 5.99,
      discountPercent: 68,
      categoryId: 'meals',
      pickupTime: 'Today, 2:00 PM - 4:00 PM',
      pickupAddress: '45 Market Lane',
      distanceKm: 1.2,
      rating: 4.6,
      quantityLeft: 5,
      tags: ['Hot meal', 'Gluten-free option'],
    ),
    FoodItem(
      id: 'food_3',
      name: 'Organic Veggie Box',
      description:
          'Seasonal organic vegetables and fruits that didn\'t make it to shelves. Still perfectly fresh and delicious.',
      restaurantName: 'Farm Fresh Co.',
      imageUrl:
          'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=800&h=600&fit=crop',
      originalPrice: 15.00,
      discountedPrice: 4.50,
      discountPercent: 70,
      categoryId: 'produce',
      pickupTime: 'Today, 5:00 PM - 7:00 PM',
      pickupAddress: '78 Garden Road',
      distanceKm: 2.1,
      rating: 4.9,
      quantityLeft: 8,
      tags: ['Organic', 'Vegan'],
    ),
    FoodItem(
      id: 'food_4',
      name: 'Pastry & Coffee Bundle',
      description:
          'Assorted pastries paired with premium coffee beans. Rescue your afternoon treat at an unbeatable price.',
      restaurantName: 'Morning Brew Café',
      imageUrl:
          'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=800&h=600&fit=crop',
      originalPrice: 12.00,
      discountedPrice: 3.99,
      discountPercent: 67,
      categoryId: 'cafe',
      pickupTime: 'Today, 4:00 PM - 6:00 PM',
      pickupAddress: '12 Coffee Ave',
      distanceKm: 0.5,
      rating: 4.7,
      quantityLeft: 6,
      tags: ['Coffee', 'Pastries'],
    ),
    FoodItem(
      id: 'food_5',
      name: 'Sushi Platter Rescue',
      description:
          'Premium sushi rolls and nigiri from today\'s service. Enjoy restaurant-quality sushi at a fraction of the price.',
      restaurantName: 'Sakura Sushi',
      imageUrl:
          'https://images.unsplash.com/photo-1579584425558c7ce3e917a9b?w=800&h=600&fit=crop',
      originalPrice: 32.00,
      discountedPrice: 9.99,
      discountPercent: 69,
      categoryId: 'sushi',
      pickupTime: 'Today, 9:00 PM - 10:00 PM',
      pickupAddress: '200 Harbor Blvd',
      distanceKm: 3.4,
      rating: 4.5,
      quantityLeft: 2,
      tags: ['Seafood', 'Limited'],
    ),
    FoodItem(
      id: 'food_6',
      name: 'Family Dinner Box',
      description:
          'Large portion family-style meals including protein, vegetables, and rice. Feeds 3-4 people comfortably.',
      restaurantName: 'Home Plate Diner',
      imageUrl:
          'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=800&h=600&fit=crop',
      originalPrice: 28.00,
      discountedPrice: 8.50,
      discountPercent: 70,
      categoryId: 'meals',
      pickupTime: 'Today, 7:00 PM - 9:00 PM',
      pickupAddress: '55 Main Street',
      distanceKm: 1.8,
      rating: 4.4,
      quantityLeft: 4,
      tags: ['Family size', 'Comfort food'],
    ),
    FoodItem(
      id: 'food_7',
      name: 'Artisan Bread Selection',
      description:
          'Handcrafted sourdough, baguettes, and specialty loaves baked fresh this morning.',
      restaurantName: 'Crust & Crumb',
      imageUrl:
          'https://images.unsplash.com/photo-1549931319-a545dcf3bc73?w=800&h=600&fit=crop',
      originalPrice: 14.00,
      discountedPrice: 4.25,
      discountPercent: 70,
      categoryId: 'bakery',
      pickupTime: 'Tomorrow, 8:00 AM - 10:00 AM',
      pickupAddress: '90 Baker Street',
      distanceKm: 1.0,
      rating: 4.8,
      quantityLeft: 7,
      tags: ['Artisan', 'Sourdough'],
    ),
    FoodItem(
      id: 'food_8',
      name: 'Smoothie Bowl Pack',
      description:
          'Pre-made acai and fruit smoothie bowls with granola toppings. Healthy, delicious, and ready to go.',
      restaurantName: 'Blend Bar',
      imageUrl:
          'https://images.unsplash.com/photo-1590301157890-4810ed352733?w=800&h=600&fit=crop',
      originalPrice: 16.00,
      discountedPrice: 5.50,
      discountPercent: 66,
      categoryId: 'cafe',
      pickupTime: 'Today, 3:00 PM - 5:00 PM',
      pickupAddress: '33 Wellness Way',
      distanceKm: 2.5,
      rating: 4.6,
      quantityLeft: 5,
      tags: ['Healthy', 'Vegan'],
    ),
    FoodItem(
      id: 'food_9',
      name: 'Pizza Night Rescue',
      description: 'Whole surplus pizzas and slices from evening service. Cheese and veggie options.',
      restaurantName: 'Bella Napoli',
      imageUrl:
          'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=800&h=600&fit=crop',
      originalPrice: 22.00,
      discountedPrice: 6.99,
      discountPercent: 68,
      categoryId: 'meals',
      pickupTime: 'Today, 10:00 PM - 11:00 PM',
      pickupAddress: '15 Italian Way',
      distanceKm: 1.5,
      rating: 4.3,
      quantityLeft: 4,
      tags: ['Italian', 'Vegetarian option'],
    ),
    FoodItem(
      id: 'food_10',
      name: 'Deli Sandwich Pack',
      description: 'Gourmet sandwiches, wraps, and sides from the deli counter closing time.',
      restaurantName: 'Corner Deli',
      imageUrl:
          'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=800&h=600&fit=crop',
      originalPrice: 14.50,
      discountedPrice: 4.99,
      discountPercent: 66,
      categoryId: 'meals',
      pickupTime: 'Today, 8:00 PM - 9:00 PM',
      pickupAddress: '88 Deli Street',
      distanceKm: 0.9,
      rating: 4.5,
      quantityLeft: 6,
      tags: ['Quick bite'],
    ),
    FoodItem(
      id: 'food_11',
      name: 'Cupcake Dozen Rescue',
      description: 'Assorted cupcakes and muffins baked fresh today. Perfect for parties or treats.',
      restaurantName: 'Sweet Spot',
      imageUrl:
          'https://images.unsplash.com/photo-1486427948969-1f234df08a3b?w=800&h=600&fit=crop',
      originalPrice: 20.00,
      discountedPrice: 6.00,
      discountPercent: 70,
      categoryId: 'bakery',
      pickupTime: 'Today, 5:30 PM - 7:30 PM',
      pickupAddress: '22 Sugar Lane',
      distanceKm: 1.3,
      rating: 4.7,
      quantityLeft: 3,
      tags: ['Dessert', 'Party'],
    ),
    FoodItem(
      id: 'food_12',
      name: 'Taco Fiesta Box',
      description: 'Surplus tacos, burritos, and sides from our busiest taco night.',
      restaurantName: 'El Camino',
      imageUrl:
          'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?w=800&h=600&fit=crop',
      originalPrice: 19.00,
      discountedPrice: 5.50,
      discountPercent: 71,
      categoryId: 'meals',
      pickupTime: 'Today, 9:30 PM - 10:30 PM',
      pickupAddress: '40 Fiesta Blvd',
      distanceKm: 2.8,
      rating: 4.4,
      quantityLeft: 5,
      tags: ['Mexican', 'Spicy'],
    ),
  ];

  static List<FoodListing> initialListings = [
    FoodListing(
      id: 'listing_1',
      title: 'Surprise Bakery Box',
      description: 'Mixed pastries and breads',
      imageUrl:
          'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=400&h=300&fit=crop',
      originalPrice: 24.99,
      discountedPrice: 7.99,
      quantity: 10,
      pickupTime: '6:00 PM - 8:00 PM',
      categoryId: 'bakery',
      isActive: true,
      soldCount: 47,
    ),
    FoodListing(
      id: 'listing_2',
      title: 'Chef\'s Lunch Surprise',
      description: 'Daily surplus meals',
      imageUrl:
          'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400&h=300&fit=crop',
      originalPrice: 18.50,
      discountedPrice: 5.99,
      quantity: 8,
      pickupTime: '2:00 PM - 4:00 PM',
      categoryId: 'meals',
      isActive: true,
      soldCount: 32,
    ),
    FoodListing(
      id: 'listing_3',
      title: 'Organic Veggie Box',
      description: 'Fresh produce rescue',
      imageUrl:
          'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=400&h=300&fit=crop',
      originalPrice: 15.00,
      discountedPrice: 4.50,
      quantity: 15,
      pickupTime: '5:00 PM - 7:00 PM',
      categoryId: 'produce',
      isActive: false,
      soldCount: 89,
    ),
  ];

  static final restaurants = <Restaurant>[
    Restaurant(
      id: 'rest_1',
      name: 'Green Leaf Bakery',
      description:
          'Artisan bakery crafting organic breads and pastries daily. Join us in rescuing today\'s surplus before closing.',
      imageUrl:
          'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=200&h=200&fit=crop',
      coverUrl:
          'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=800&h=400&fit=crop',
      address: '123 Eco Street, Downtown',
      rating: 4.8,
      reviewCount: 234,
      openHours: 'Mon–Sun · 7 AM – 8 PM',
      phone: '+1 (555) 201-4400',
      mealsRescued: 1840,
      categoryIds: ['bakery'],
    ),
    Restaurant(
      id: 'rest_2',
      name: 'Urban Kitchen',
      description:
          'Modern bistro with seasonal menus. Our surprise bags feature chef selections from lunch service.',
      imageUrl:
          'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=200&h=200&fit=crop',
      coverUrl:
          'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800&h=400&fit=crop',
      address: '45 Market Lane',
      rating: 4.6,
      reviewCount: 189,
      openHours: 'Tue–Sun · 11 AM – 10 PM',
      phone: '+1 (555) 201-4401',
      mealsRescued: 920,
      categoryIds: ['meals'],
    ),
    Restaurant(
      id: 'rest_3',
      name: 'Morning Brew Café',
      description: 'Specialty coffee and fresh pastries. Evening rescue bags are a local favorite.',
      imageUrl:
          'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=200&h=200&fit=crop',
      coverUrl:
          'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=800&h=400&fit=crop',
      address: '12 Coffee Ave',
      rating: 4.7,
      reviewCount: 312,
      openHours: 'Daily · 6 AM – 7 PM',
      phone: '+1 (555) 201-4402',
      mealsRescued: 2100,
      categoryIds: ['cafe', 'bakery'],
    ),
    Restaurant(
      id: 'rest_4',
      name: 'Sakura Sushi',
      description: 'Premium sushi bar reducing end-of-day waste with discounted platters.',
      imageUrl:
          'https://images.unsplash.com/photo-1579584425558c7ce3e917a9b?w=200&h=200&fit=crop',
      coverUrl:
          'https://images.unsplash.com/photo-1579584425558c7ce3e917a9b?w=800&h=400&fit=crop',
      address: '200 Harbor Blvd',
      rating: 4.5,
      reviewCount: 156,
      openHours: 'Wed–Mon · 12 PM – 11 PM',
      phone: '+1 (555) 201-4403',
      mealsRescued: 640,
      categoryIds: ['sushi', 'meals'],
    ),
    Restaurant(
      id: 'rest_5',
      name: 'Farm Fresh Co.',
      description: 'Organic produce market rescuing perfectly good fruits and vegetables daily.',
      imageUrl:
          'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=200&h=200&fit=crop',
      coverUrl:
          'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=800&h=400&fit=crop',
      address: '78 Garden Road',
      rating: 4.9,
      reviewCount: 278,
      openHours: 'Daily · 8 AM – 8 PM',
      phone: '+1 (555) 201-4404',
      mealsRescued: 3200,
      categoryIds: ['produce'],
    ),
    Restaurant(
      id: 'rest_6',
      name: 'Home Plate Diner',
      description: 'Classic American comfort food with generous portions and daily rescue boxes.',
      imageUrl:
          'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=200&h=200&fit=crop',
      coverUrl:
          'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=800&h=400&fit=crop',
      address: '55 Main Street',
      rating: 4.4,
      reviewCount: 142,
      openHours: 'Daily · 7 AM – 10 PM',
      phone: '+1 (555) 201-4405',
      mealsRescued: 780,
      categoryIds: ['meals'],
    ),
    Restaurant(
      id: 'rest_7',
      name: 'Crust & Crumb',
      description: 'Handcrafted sourdough and European-style breads baked fresh every morning.',
      imageUrl:
          'https://images.unsplash.com/photo-1549931319-a545dcf3bc73?w=200&h=200&fit=crop',
      coverUrl:
          'https://images.unsplash.com/photo-1549931319-a545dcf3bc73?w=800&h=400&fit=crop',
      address: '90 Baker Street',
      rating: 4.8,
      reviewCount: 201,
      openHours: 'Mon–Sat · 6 AM – 6 PM',
      phone: '+1 (555) 201-4406',
      mealsRescued: 1100,
      categoryIds: ['bakery'],
    ),
    Restaurant(
      id: 'rest_8',
      name: 'Blend Bar',
      description: 'Healthy smoothies, bowls, and cold-pressed juices with end-of-day rescue packs.',
      imageUrl:
          'https://images.unsplash.com/photo-1590301157890-4810ed352733?w=200&h=200&fit=crop',
      coverUrl:
          'https://images.unsplash.com/photo-1590301157890-4810ed352733?w=800&h=400&fit=crop',
      address: '33 Wellness Way',
      rating: 4.6,
      reviewCount: 167,
      openHours: 'Daily · 7 AM – 7 PM',
      phone: '+1 (555) 201-4407',
      mealsRescued: 540,
      categoryIds: ['cafe', 'produce'],
    ),
    Restaurant(
      id: 'rest_9',
      name: 'Bella Napoli',
      description: 'Authentic Italian pizzas and pastas — rescue bags filled with evening surplus.',
      imageUrl:
          'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=200&h=200&fit=crop',
      coverUrl:
          'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=800&h=400&fit=crop',
      address: '15 Italian Way',
      rating: 4.3,
      reviewCount: 198,
      openHours: 'Tue–Sun · 11 AM – 11 PM',
      phone: '+1 (555) 201-4408',
      mealsRescued: 890,
      categoryIds: ['meals'],
    ),
    Restaurant(
      id: 'rest_10',
      name: 'Corner Deli',
      description: 'Neighborhood deli with sandwiches, salads, and daily fresh rescue specials.',
      imageUrl:
          'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=200&h=200&fit=crop',
      coverUrl:
          'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=800&h=400&fit=crop',
      address: '88 Deli Street',
      rating: 4.5,
      reviewCount: 124,
      openHours: 'Mon–Sat · 8 AM – 9 PM',
      phone: '+1 (555) 201-4409',
      mealsRescued: 620,
      categoryIds: ['meals'],
    ),
    Restaurant(
      id: 'rest_11',
      name: 'Sweet Spot',
      description: 'Cupcakes, cookies, and celebration cakes — sweet rescues at unbeatable prices.',
      imageUrl:
          'https://images.unsplash.com/photo-1486427948969-1f234df08a3b?w=200&h=200&fit=crop',
      coverUrl:
          'https://images.unsplash.com/photo-1486427948969-1f234df08a3b?w=800&h=400&fit=crop',
      address: '22 Sugar Lane',
      rating: 4.7,
      reviewCount: 256,
      openHours: 'Wed–Sun · 9 AM – 8 PM',
      phone: '+1 (555) 201-4410',
      mealsRescued: 1340,
      categoryIds: ['bakery'],
    ),
    Restaurant(
      id: 'rest_12',
      name: 'El Camino',
      description: 'Vibrant Mexican kitchen serving tacos, burritos, and fiesta rescue boxes nightly.',
      imageUrl:
          'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?w=200&h=200&fit=crop',
      coverUrl:
          'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?w=800&h=400&fit=crop',
      address: '40 Fiesta Blvd',
      rating: 4.4,
      reviewCount: 173,
      openHours: 'Daily · 11 AM – 11 PM',
      phone: '+1 (555) 201-4411',
      mealsRescued: 710,
      categoryIds: ['meals'],
    ),
  ];

  static Restaurant? restaurantById(String id) {
    try {
      return restaurants.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  static Restaurant? restaurantByName(String name) {
    try {
      return restaurants.firstWhere((r) => r.name == name);
    } catch (_) {
      return null;
    }
  }

  /// Resolves restaurant for any food item (fallback uses pickup address).
  static Restaurant restaurantForFood(FoodItem food) {
    return restaurantByName(food.restaurantName) ??
        Restaurant(
          id: 'rest_${food.restaurantName.hashCode.abs()}',
          name: food.restaurantName,
          description: 'Local RE-EAT partner reducing food waste in your community.',
          imageUrl: food.imageUrl,
          coverUrl: food.imageUrl,
          address: food.pickupAddress,
          rating: food.rating,
          reviewCount: 50,
          openHours: 'See listing for hours',
          phone: '+1 (555) 201-0000',
          mealsRescued: 100,
          categoryIds: [food.categoryId],
        );
  }

  static const _defaultReviews = [
    Review(
      author: 'Sarah M.',
      avatarUrl:
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&h=100&fit=crop',
      rating: 5,
      comment: 'Amazing value! The bakery box was still warm and absolutely delicious.',
      daysAgo: 2,
    ),
    Review(
      author: 'James K.',
      avatarUrl:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&h=100&fit=crop',
      rating: 4.5,
      comment: 'Great surprise selection every time. Helping the planet feels good too.',
      daysAgo: 5,
    ),
    Review(
      author: 'Priya L.',
      avatarUrl:
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100&h=100&fit=crop',
      rating: 5,
      comment: 'Pickup was smooth and staff were friendly. Will rescue again!',
      daysAgo: 8,
    ),
  ];

  static List<Review> reviewsFor(String foodId) => _defaultReviews;

  static const onboardingPages = [
    (
      title: 'Rescue Delicious Food',
      subtitle:
          'Discover surplus meals from local restaurants, bakeries, and cafés at up to 70% off.',
      emoji: '🌿',
      gradient: [0xFF3AAE63, 0xFF2E8B57],
      lottie: 'assets/lottie/onboarding_rescue.json',
    ),
    (
      title: 'Save Money & Planet',
      subtitle:
          'Every meal you rescue reduces food waste and cuts CO₂ emissions. Good for you, great for Earth.',
      emoji: '💚',
      gradient: [0xFF10B981, 0xFF059669],
      lottie: 'assets/lottie/onboarding_eco.json',
    ),
    (
      title: 'Pick Up & Enjoy',
      subtitle:
          'Reserve your surprise bag, pick it up at the scheduled time, and enjoy premium food for less.',
      emoji: '🎉',
      gradient: [0xFF2E8B57, 0xFF1F2937],
      lottie: 'assets/lottie/onboarding_pickup.json',
    ),
  ];
}
