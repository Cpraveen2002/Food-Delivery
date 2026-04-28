import 'package:flutter/foundation.dart';

class AppState extends ChangeNotifier {
  int _cartCount = 0;

  int get cartCount => _cartCount;

  String get cartLabel {
    if (_cartCount == 0) {
      return 'Your cart is empty';
    }

    if (_cartCount == 1) {
      return '1 item in cart';
    }

    return '$_cartCount items in cart';
  }

  void addMeal() {
    _cartCount++;
    print('Added meal to cart. Total items: $_cartCount');
    notifyListeners();
  }

  void removeMeal() {
    if (_cartCount == 0) {
      print('Cart is already empty');
      return;
    }

    _cartCount--;
    notifyListeners();
  }

  void clearCart() {
    if (_cartCount == 0) {
      return;
    }

    _cartCount = 0;
    notifyListeners();
  }
}
