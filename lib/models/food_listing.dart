class FoodListing {
  const FoodListing({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.originalPrice,
    required this.discountedPrice,
    required this.quantity,
    required this.pickupTime,
    required this.categoryId,
    required this.isActive,
    required this.soldCount,
  });

  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final double originalPrice;
  final double discountedPrice;
  final int quantity;
  final String pickupTime;
  final String categoryId;
  final bool isActive;
  final int soldCount;

  int get discountPercent =>
      originalPrice > 0
          ? ((1 - discountedPrice / originalPrice) * 100).round()
          : 0;

  FoodListing copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    double? originalPrice,
    double? discountedPrice,
    int? quantity,
    String? pickupTime,
    String? categoryId,
    bool? isActive,
    int? soldCount,
  }) {
    return FoodListing(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      originalPrice: originalPrice ?? this.originalPrice,
      discountedPrice: discountedPrice ?? this.discountedPrice,
      quantity: quantity ?? this.quantity,
      pickupTime: pickupTime ?? this.pickupTime,
      categoryId: categoryId ?? this.categoryId,
      isActive: isActive ?? this.isActive,
      soldCount: soldCount ?? this.soldCount,
    );
  }
}
