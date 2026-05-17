class FoodItem {
  const FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.restaurantName,
    required this.imageUrl,
    required this.originalPrice,
    required this.discountedPrice,
    required this.discountPercent,
    required this.categoryId,
    required this.pickupTime,
    required this.pickupAddress,
    required this.distanceKm,
    required this.rating,
    required this.quantityLeft,
    required this.tags,
  });

  final String id;
  final String name;
  final String description;
  final String restaurantName;
  final String imageUrl;
  final double originalPrice;
  final double discountedPrice;
  final int discountPercent;
  final String categoryId;
  final String pickupTime;
  final String pickupAddress;
  final double distanceKm;
  final double rating;
  final int quantityLeft;
  final List<String> tags;

  FoodItem copyWith({
    String? id,
    String? name,
    String? description,
    String? restaurantName,
    String? imageUrl,
    double? originalPrice,
    double? discountedPrice,
    int? discountPercent,
    String? categoryId,
    String? pickupTime,
    String? pickupAddress,
    double? distanceKm,
    double? rating,
    int? quantityLeft,
    List<String>? tags,
  }) {
    return FoodItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      restaurantName: restaurantName ?? this.restaurantName,
      imageUrl: imageUrl ?? this.imageUrl,
      originalPrice: originalPrice ?? this.originalPrice,
      discountedPrice: discountedPrice ?? this.discountedPrice,
      discountPercent: discountPercent ?? this.discountPercent,
      categoryId: categoryId ?? this.categoryId,
      pickupTime: pickupTime ?? this.pickupTime,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      distanceKm: distanceKm ?? this.distanceKm,
      rating: rating ?? this.rating,
      quantityLeft: quantityLeft ?? this.quantityLeft,
      tags: tags ?? this.tags,
    );
  }
}
