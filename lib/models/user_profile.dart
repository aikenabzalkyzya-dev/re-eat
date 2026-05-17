class UserProfile {
  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.avatarUrl,
    required this.isBusiness,
    required this.mealsRescued,
    required this.moneySaved,
    required this.co2SavedKg,
  });

  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final bool isBusiness;
  final int mealsRescued;
  final double moneySaved;
  final double co2SavedKg;

  UserProfile copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    bool? isBusiness,
    int? mealsRescued,
    double? moneySaved,
    double? co2SavedKg,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isBusiness: isBusiness ?? this.isBusiness,
      mealsRescued: mealsRescued ?? this.mealsRescued,
      moneySaved: moneySaved ?? this.moneySaved,
      co2SavedKg: co2SavedKg ?? this.co2SavedKg,
    );
  }
}
