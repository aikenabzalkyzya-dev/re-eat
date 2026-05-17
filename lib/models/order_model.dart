enum OrderStatus { active, completed, cancelled }

class OrderModel {
  const OrderModel({
    required this.id,
    required this.foodId,
    required this.foodName,
    required this.imageUrl,
    required this.restaurantName,
    required this.restaurantId,
    required this.totalPrice,
    required this.pickupTime,
    required this.pickupAddress,
    required this.pickupCode,
    required this.status,
    required this.createdAt,
    required this.quantity,
  });

  final String id;
  final String foodId;
  final String foodName;
  final String imageUrl;
  final String restaurantName;
  final String restaurantId;
  final double totalPrice;
  final String pickupTime;
  final String pickupAddress;
  final String pickupCode;
  final OrderStatus status;
  final DateTime createdAt;
  final int quantity;

  OrderModel copyWith({
    String? id,
    String? foodId,
    String? foodName,
    String? imageUrl,
    String? restaurantName,
    String? restaurantId,
    double? totalPrice,
    String? pickupTime,
    String? pickupAddress,
    String? pickupCode,
    OrderStatus? status,
    DateTime? createdAt,
    int? quantity,
  }) {
    return OrderModel(
      id: id ?? this.id,
      foodId: foodId ?? this.foodId,
      foodName: foodName ?? this.foodName,
      imageUrl: imageUrl ?? this.imageUrl,
      restaurantName: restaurantName ?? this.restaurantName,
      restaurantId: restaurantId ?? this.restaurantId,
      totalPrice: totalPrice ?? this.totalPrice,
      pickupTime: pickupTime ?? this.pickupTime,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      pickupCode: pickupCode ?? this.pickupCode,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      quantity: quantity ?? this.quantity,
    );
  }
}
