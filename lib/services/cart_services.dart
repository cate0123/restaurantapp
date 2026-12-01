import 'package:flutter/foundation.dart';


class FoodItem {
  final String name;
  final String description;
  final double price;
  final String image; // leave '' to show a placeholder icon

  const FoodItem({
    required this.name,
    required this.description,
    required this.price,
    this.image = '',
  });
}

class CartItem {
  final FoodItem food;
  int quantity;

  CartItem({required this.food, this.quantity = 1});

  double get total => food.price * quantity;
}

/// Simple app-wide cart. Use CartService.instance from any screen.
class CartService {
  CartService._();
  static final CartService instance = CartService._();

  final ValueNotifier<List<CartItem>> items = ValueNotifier<List<CartItem>>([]);

  void add(FoodItem food) {
    final list = List<CartItem>.from(items.value);
    final index = list.indexWhere((c) => c.food.name == food.name);
    if (index >= 0) {
      list[index].quantity++;
    } else {
      list.add(CartItem(food: food));
    }
    items.value = list;
  }

  void decrease(FoodItem food) {
    final list = List<CartItem>.from(items.value);
    final index = list.indexWhere((c) => c.food.name == food.name);
    if (index < 0) return;
    if (list[index].quantity > 1) {
      list[index].quantity--;
    } else {
      list.removeAt(index);
    }
    items.value = list;
  }

  void remove(FoodItem food) {
    items.value =
        items.value.where((c) => c.food.name != food.name).toList();
  }

  void clear() => items.value = [];

  int get count => items.value.fold(0, (sum, c) => sum + c.quantity);

  double get total => items.value.fold(0.0, (sum, c) => sum + c.total);
}