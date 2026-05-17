class Restaurant {
  const Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.coverUrl,
    required this.address,
    required this.rating,
    required this.reviewCount,
    required this.openHours,
    required this.phone,
    required this.mealsRescued,
    required this.categoryIds,
  });

  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String coverUrl;
  final String address;
  final double rating;
  final int reviewCount;
  final String openHours;
  final String phone;
  final int mealsRescued;
  final List<String> categoryIds;
}
