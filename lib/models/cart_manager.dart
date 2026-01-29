import 'package:flutter/foundation.dart';

class CartItem {
  final String id;
  final String name;
  final double price;
  final int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
  });
}

class CartManager extends ChangeNotifier {
  final _items = <CartItem>[];

  List<CartItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  int get totalItems => _items.length;

  double get totalCost =>
      _items.fold(0, (sum, item) => sum + item.price * item.quantity);

  CartItem itemAt(int index) => _items[index];

  void addItem(CartItem item) {
    _items.add(item);
    notifyListeners();
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  void resetCart() {
    _items.clear();
    notifyListeners();
  }
}
