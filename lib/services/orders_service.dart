import 'package:flutter/foundation.dart';
import 'cart_services.dart';
import 'notification_service.dart';

class Order {
  final String id;
  final DateTime date;
  final List<CartItem> items;
  final double total;
  final String paymentMethod;
  final String name;
  final String phone;
  final String address;
  final String notes;
  final String userEmail; // which account placed the order
  String status;

  Order({
    required this.id,
    required this.date,
    required this.items,
    required this.total,
    required this.paymentMethod,
    required this.name,
    required this.phone,
    required this.address,
    this.notes = '',
    this.userEmail = '',
    this.status = 'Placed',
  });
}

/// App-wide list of placed orders (in memory only for now).
class OrdersService {
  OrdersService._();
  static final OrdersService instance = OrdersService._();

  final ValueNotifier<List<Order>> orders = ValueNotifier<List<Order>>([]);
  int _counter = 1000;

  Order place({
    required List<CartItem> items,
    required double total,
    required String paymentMethod,
    required String name,
    required String phone,
    required String address,
    String notes = '',
    String userEmail = '',
  }) {
    _counter++;
    final order = Order(
      id: 'ORD-$_counter',
      date: DateTime.now(),
      // copy so later cart changes don't affect the saved order
      items: items
          .map((c) => CartItem(food: c.food, quantity: c.quantity))
          .toList(),
      total: total,
      paymentMethod: paymentMethod,
      name: name,
      phone: phone,
      address: address,
      notes: notes,
      userEmail: userEmail,
    );
    // newest first
    orders.value = [order, ...orders.value];

    // in-app notification for the new order
    NotificationsService.instance.add(
      title: 'Order placed',
      message: 'Your order ${order.id} was placed on '
          '${formatDateTime(order.date)}. '
          'Total: R ${order.total.toStringAsFixed(2)}.',
    );

    return order;
  }
}