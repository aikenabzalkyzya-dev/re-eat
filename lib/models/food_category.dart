class FoodCategory {
  const FoodCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });

  final String id;
  final String name;
  final String icon;
  final int color;

  FoodCategory copyWith({String? id, String? name, String? icon, int? color}) {
    return FoodCategory(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
    );
  }
}
