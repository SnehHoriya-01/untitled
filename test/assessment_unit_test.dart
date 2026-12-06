import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/core/models/food_item.dart';
import 'package:untitled/core/models/food_order.dart';
import 'package:untitled/core/models/restaurant.dart';

void main() {
  group('Assessment Data Model Tests', () {
    test('Restaurant model initialization', () {
      const restaurant = Restaurant(
        id: 'r1',
        name: 'Bella Italia Bistro',
        cuisine: 'Italian',
        rating: 4.8,
      );

      expect(restaurant.id, 'r1');
      expect(restaurant.name, 'Bella Italia Bistro');
      expect(restaurant.cuisine, 'Italian');
      expect(restaurant.rating, 4.8);
    });

    test('FoodOrder model toMap and fromMap serialization', () {
      const order = FoodOrder(id: 1, itemName: 'Pepperoni Pizza', quantity: 2);
      final map = order.toMap();

      expect(map['id'], 1);
      expect(map['item_name'], 'Pepperoni Pizza');
      expect(map['quantity'], 2);

      final deserializedOrder = FoodOrder.fromMap(map);
      expect(deserializedOrder.id, 1);
      expect(deserializedOrder.itemName, 'Pepperoni Pizza');
      expect(deserializedOrder.quantity, 2);
    });

    test('FoodItem model toMap and fromMap serialization', () {
      const item = FoodItem(
        id: 'f1',
        name: 'Truffle Burger',
        price: 14.99,
        description: 'Black truffle mayo Angus burger',
      );
      final map = item.toMap();

      expect(map['item_id'], 'f1');
      expect(map['name'], 'Truffle Burger');
      expect(map['price'], 14.99);

      final deserializedItem = FoodItem.fromMap(map);
      expect(deserializedItem.id, 'f1');
      expect(deserializedItem.name, 'Truffle Burger');
      expect(deserializedItem.price, 14.99);
    });
  });

  group('Validation Logic Tests (Task 2 & Task 4)', () {
    test('Task 2 Phone number validation logic (exactly 10 digits)', () {
      final phoneRegex = RegExp(r'^\d{10}$');

      expect(phoneRegex.hasMatch('9876543210'), isTrue);
      expect(phoneRegex.hasMatch('12345'), isFalse);
      expect(phoneRegex.hasMatch('12345678901'), isFalse);
      expect(phoneRegex.hasMatch('987654321a'), isFalse);
    });

    test('Task 4 Quantity validation logic (positive integer)', () {
      int? parseQuantity(String text) {
        final val = int.tryParse(text.trim());
        if (val != null && val > 0) return val;
        return null;
      }

      expect(parseQuantity('3'), 3);
      expect(parseQuantity('0'), isNull);
      expect(parseQuantity('-2'), isNull);
      expect(parseQuantity('abc'), isNull);
    });
  });
}
