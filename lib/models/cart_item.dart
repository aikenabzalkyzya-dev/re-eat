class CartItem {
  const CartItem({
    required this.foodId,
    required this.quantity,
    required this.addedAt,
  });

  final String foodId;
  final int quantity;
  final DateTime addedAt;

  CartItem copyWith({String? foodId, int? quantity, DateTime? addedAt}) {
    return CartItem(
      foodId: foodId ?? this.foodId,
      quantity: quantity ?? this.quantity,
      addedAt: addedAt ?? this.addedAt,
    );
  }
}
