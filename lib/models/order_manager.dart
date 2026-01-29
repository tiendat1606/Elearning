import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'cart_manager.dart';

class Order {
  final Set<int> selectedSegment;
  final TimeOfDay? selectedTime;
  final DateTime? selectedDate;
  final String name;
  final List<CartItem> items;

  const Order({
    required this.selectedSegment,
    required this.selectedTime,
    required this.selectedDate,
    required this.name,
    required this.items,
  });

  String getFormattedOrderInfo() {
    final aDate = selectedDate;
    final aTime = selectedTime;

    if (aDate == null || aTime == null) {
      return 'Not scheduled';
    }

    final date = DateFormat('yyyy-MM-dd').format(aDate);
    final time = '${aTime.hour}:${aTime.minute.toString().padLeft(2, '0')}';

    return '$date at $time';
  }
}

class OrderManager extends ChangeNotifier {
  final _orders = <Order>[];

  List<Order> get orders => List.unmodifiable(_orders);
  int get totalOrders => _orders.length;

  void addOrder(Order order) {
    _orders.add(order);
    notifyListeners();
  }
}
