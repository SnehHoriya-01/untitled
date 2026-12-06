class FoodOrder {
  final int? id;
  final String itemName;
  final int quantity;

  const FoodOrder({
    this.id,
    required this.itemName,
    required this.quantity,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'item_name': itemName,
      'quantity': quantity,
    };
  }

  factory FoodOrder.fromMap(Map<String, dynamic> map) {
    return FoodOrder(
      id: map['id'] as int?,
      itemName: map['item_name'] as String,
      quantity: map['quantity'] as int,
    );
  }
}
