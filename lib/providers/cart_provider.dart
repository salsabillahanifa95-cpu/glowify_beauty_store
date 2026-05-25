import 'package:flutter/material.dart';

import '../models/product.dart';

/// 🔥 CART ITEM MODEL
class CartItem {
  final Product product;

  int qty;

  CartItem({required this.product, this.qty = 1});
}

class CartProvider extends ChangeNotifier {
  /// 🔥 PRIVATE CART
  final List<CartItem> _cart = [];

  /// 🔥 GET CART
  List<CartItem> get cart => _cart;
  List<CartItem> get items => _cart;

  /// 🔥 TOTAL ITEM
  int get totalItems => _cart.fold(0, (sum, item) => sum + item.qty);

  /// 🔥 TOTAL PRICE
  double get totalPrice =>
      _cart.fold(0, (sum, item) => sum + (item.product.price * item.qty));

  /// 🔥 ADD PRODUCT
  void add(Product p) {
    final index = _cart.indexWhere((e) => e.product.id == p.id);

    if (index >= 0) {
      _cart[index].qty++;
    } else {
      _cart.add(CartItem(product: p));
    }

    notifyListeners();
  }

  /// 🔥 REMOVE PRODUCT
  void remove(Product p) {
    _cart.removeWhere((e) => e.product.id == p.id);

    notifyListeners();
  }

  /// 🔥 INCREASE QTY
  void increaseQty(Product p) {
    final index = _cart.indexWhere((e) => e.product.id == p.id);

    if (index >= 0) {
      _cart[index].qty++;

      notifyListeners();
    }
  }

  /// 🔥 DECREASE QTY
  void decreaseQty(Product p) {
    final index = _cart.indexWhere((e) => e.product.id == p.id);

    if (index >= 0) {
      if (_cart[index].qty > 1) {
        _cart[index].qty--;
      } else {
        _cart.removeAt(index);
      }

      notifyListeners();
    }
  }

  /// 🔥 CLEAR CART
  void clear() {
    _cart.clear();

    notifyListeners();
  }
}
