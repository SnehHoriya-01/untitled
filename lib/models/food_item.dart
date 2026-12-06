class FoodItem {
  final String id;
  final String name;
  final double price;
  final String description;

  const FoodItem({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'item_id': id,
      'name': name,
      'price': price,
      'description': description,
    };
  }

  factory FoodItem.fromMap(Map<String, dynamic> map) {
    return FoodItem(
      id: map['item_id'] as String,
      name: map['name'] as String,
      price: (map['price'] as num).toDouble(),
      description: map['description'] as String,
    );
  }
}
