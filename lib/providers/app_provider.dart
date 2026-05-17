import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../models/cart_item.dart';
import '../models/food_item.dart';
import '../models/food_listing.dart';
import '../models/food_sort.dart';
import '../models/order_model.dart';
import '../models/user_profile.dart';
import '../services/dummy_data.dart';

class AppProvider extends ChangeNotifier {
  AppProvider() {
    _init();
  }

  static const _onboardingKey = 'onboarding_done';
  static const _loggedInKey = 'logged_in';
  static const _favoritesKey = 'favorites';

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final _uuid = const Uuid();
  StreamSubscription<User?>? _authSubscription;
  bool _onboardingDone = false;
  bool _loggedIn = false;
  bool _initialized = false;
  String _searchQuery = '';
  String _selectedCategoryId = 'all';
  FoodSort _foodSort = FoodSort.nearest;
  double _maxDistanceKm = 5.0;
  int _minDiscountPercent = 0;
  final Set<String> _favoriteIds = {};
  final List<CartItem> _cart = [];
  final List<OrderModel> _orders = [];
  List<FoodListing> _listings = [];
  UserProfile _user = DummyData.userProfile;

  bool get onboardingDone => _onboardingDone;
  bool get loggedIn => _loggedIn;
  bool get initialized => _initialized;
  String get searchQuery => _searchQuery;
  String get selectedCategoryId => _selectedCategoryId;
  FoodSort get foodSort => _foodSort;
  double get maxDistanceKm => _maxDistanceKm;
  int get minDiscountPercent => _minDiscountPercent;
  UserProfile get user => _user;
  List<CartItem> get cart => List.unmodifiable(_cart);
  List<OrderModel> get orders => List.unmodifiable(_orders);
  List<FoodListing> get listings => List.unmodifiable(_listings);

  List<FoodItem> get filteredFoods {
    var items = DummyData.foodItems;
    if (_selectedCategoryId != 'all') {
      items = items.where((f) => f.categoryId == _selectedCategoryId).toList();
    }
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      items = items
          .where(
            (f) =>
                f.name.toLowerCase().contains(q) ||
                f.restaurantName.toLowerCase().contains(q) ||
                f.tags.any((t) => t.toLowerCase().contains(q)),
          )
          .toList();
    }
    items = items
        .where(
          (f) =>
              f.distanceKm <= _maxDistanceKm &&
              f.discountPercent >= _minDiscountPercent,
        )
        .toList();

    items = switch (_foodSort) {
      FoodSort.nearest => [
        ...items,
      ]..sort((a, b) => a.distanceKm.compareTo(b.distanceKm)),
      FoodSort.priceLow => [
        ...items,
      ]..sort((a, b) => a.discountedPrice.compareTo(b.discountedPrice)),
      FoodSort.priceHigh => [
        ...items,
      ]..sort((a, b) => b.discountedPrice.compareTo(a.discountedPrice)),
      FoodSort.bestDiscount => [
        ...items,
      ]..sort((a, b) => b.discountPercent.compareTo(a.discountPercent)),
    };
    return items;
  }

  List<FoodItem> get favoriteFoods =>
      DummyData.foodItems.where((f) => _favoriteIds.contains(f.id)).toList();

  List<OrderModel> get activeOrders =>
      _orders.where((o) => o.status == OrderStatus.active).toList();

  List<OrderModel> get completedOrders =>
      _orders.where((o) => o.status == OrderStatus.completed).toList();

  double get cartTotal {
    double total = 0;
    for (final item in _cart) {
      final food = _foodById(item.foodId);
      if (food != null) total += food.discountedPrice * item.quantity;
    }
    return total;
  }

  int get cartItemCount => _cart.fold(0, (sum, c) => sum + c.quantity);

  bool isFavorite(String foodId) => _favoriteIds.contains(foodId);

  FoodItem? foodById(String id) => _foodById(id);

  List<FoodItem> foodsForRestaurant(String restaurantName) => DummyData
      .foodItems
      .where((f) => f.restaurantName == restaurantName)
      .toList();

  Future<void> _init() async {
    final prefs = await SharedPreferences.getInstance();
    _onboardingDone = prefs.getBool(_onboardingKey) ?? false;
    _syncFirebaseUser(_auth.currentUser);
    _favoriteIds.addAll(prefs.getStringList(_favoritesKey) ?? []);
    _listings = List.from(DummyData.initialListings);
    _initialized = true;
    _authSubscription = _auth.authStateChanges().listen((user) async {
      _syncFirebaseUser(user);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_loggedInKey, user != null);
      notifyListeners();
    });
    notifyListeners();
  }

  void _syncFirebaseUser(User? user) {
    _loggedIn = user != null;
    if (user == null) return;

    final fallbackName = user.email?.split('@').first ?? _user.name;
    _user = _user.copyWith(
      id: user.uid,
      name: user.displayName?.trim().isNotEmpty == true
          ? user.displayName!.trim()
          : fallbackName,
      email: user.email ?? _user.email,
      avatarUrl: user.photoURL ?? _user.avatarUrl,
    );
  }

  FoodItem? _foodById(String id) {
    try {
      return DummyData.foodItems.firstWhere((f) => f.id == id);
    } catch (_) {
      return null;
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  void setFoodSort(FoodSort sort) {
    _foodSort = sort;
    notifyListeners();
  }

  void setMaxDistance(double km) {
    _maxDistanceKm = km;
    notifyListeners();
  }

  void setMinDiscount(int percent) {
    _minDiscountPercent = percent;
    notifyListeners();
  }

  void resetFilters() {
    _foodSort = FoodSort.nearest;
    _maxDistanceKm = 5.0;
    _minDiscountPercent = 0;
    _selectedCategoryId = 'all';
    _searchQuery = '';
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    _onboardingDone = true;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
  }

  Future<void> login({required String email, required String password}) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    _syncFirebaseUser(credential.user);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, true);
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await credential.user?.updateDisplayName(name.trim());
    await credential.user?.reload();
    _syncFirebaseUser(_auth.currentUser ?? credential.user);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, true);
  }

  Future<void> sendPasswordReset(String email) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  Future<void> logout() async {
    await _auth.signOut();
    _loggedIn = false;
    _cart.clear();
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, false);
  }

  Future<void> toggleFavorite(String foodId) async {
    if (_favoriteIds.contains(foodId)) {
      _favoriteIds.remove(foodId);
    } else {
      _favoriteIds.add(foodId);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favoritesKey, _favoriteIds.toList());
  }

  void addToCart(String foodId, {int quantity = 1}) {
    final index = _cart.indexWhere((c) => c.foodId == foodId);
    if (index >= 0) {
      _cart[index] = _cart[index].copyWith(
        quantity: _cart[index].quantity + quantity,
      );
    } else {
      _cart.add(
        CartItem(foodId: foodId, quantity: quantity, addedAt: DateTime.now()),
      );
    }
    notifyListeners();
  }

  void updateCartQuantity(String foodId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(foodId);
      return;
    }
    final index = _cart.indexWhere((c) => c.foodId == foodId);
    if (index >= 0) {
      _cart[index] = _cart[index].copyWith(quantity: quantity);
      notifyListeners();
    }
  }

  void removeFromCart(String foodId) {
    _cart.removeWhere((c) => c.foodId == foodId);
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  List<OrderModel> checkout() {
    final newOrders = <OrderModel>[];
    for (final item in _cart) {
      final food = _foodById(item.foodId);
      if (food == null) continue;
      final restaurant = DummyData.restaurantForFood(food);
      final orderId = _uuid.v4();
      newOrders.add(
        OrderModel(
          id: orderId,
          foodId: food.id,
          foodName: food.name,
          imageUrl: food.imageUrl,
          restaurantName: food.restaurantName,
          restaurantId: restaurant.id,
          totalPrice: food.discountedPrice * item.quantity,
          pickupTime: food.pickupTime,
          pickupAddress: food.pickupAddress,
          pickupCode: 'RE-${orderId.substring(0, 8).toUpperCase()}',
          status: OrderStatus.active,
          createdAt: DateTime.now(),
          quantity: item.quantity,
        ),
      );
    }
    _orders.insertAll(0, newOrders);
    _user = _user.copyWith(
      mealsRescued: _user.mealsRescued + _cart.length,
      moneySaved: _user.moneySaved + cartTotal,
      co2SavedKg: _user.co2SavedKg + _cart.length * 0.6,
    );
    _cart.clear();
    notifyListeners();
    return newOrders;
  }

  void completeOrder(String orderId) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index >= 0) {
      _orders[index] = _orders[index].copyWith(status: OrderStatus.completed);
      notifyListeners();
    }
  }

  void cancelOrder(String orderId) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index >= 0) {
      _orders[index] = _orders[index].copyWith(status: OrderStatus.cancelled);
      notifyListeners();
    }
  }

  OrderModel? orderById(String id) {
    try {
      return _orders.firstWhere((o) => o.id == id);
    } catch (_) {
      return null;
    }
  }

  List<OrderModel> get cancelledOrders =>
      _orders.where((o) => o.status == OrderStatus.cancelled).toList();

  void updateProfile({String? name, String? email}) {
    _user = _user.copyWith(name: name, email: email);
    notifyListeners();
  }

  void addListing(FoodListing listing) {
    _listings.insert(0, listing);
    notifyListeners();
  }

  void updateListing(FoodListing listing) {
    final index = _listings.indexWhere((l) => l.id == listing.id);
    if (index >= 0) {
      _listings[index] = listing;
      notifyListeners();
    }
  }

  void deleteListing(String id) {
    _listings.removeWhere((l) => l.id == id);
    notifyListeners();
  }

  FoodListing? listingById(String id) {
    try {
      return _listings.firstWhere((l) => l.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }
}
