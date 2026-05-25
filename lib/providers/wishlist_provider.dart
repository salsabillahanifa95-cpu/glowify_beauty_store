import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/product.dart';

class WishlistProvider extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;

  WishlistProvider() {
    loadWishlist();
  }

  /// ❤️ TOGGLE
  void toggle(Product p) {
    if (_items.any((e) => e.id == p.id)) {
      _items.removeWhere((e) => e.id == p.id);
    } else {
      _items.add(p);
    }

    saveWishlist();

    notifyListeners();
  }

  /// ❤️ CHECK FAVORITE
  bool isFavorite(Product p) {
    return _items.any((e) => e.id == p.id);
  }

  /// 💾 SAVE WISHLIST
  Future<void> saveWishlist() async {
    final prefs = await SharedPreferences.getInstance();

    final data = _items.map((e) {
      return jsonEncode({
        'id': e.id,

        'title': e.title,

        'price': e.price,

        'image': e.image,

        'description': e.description,

        'category': e.category,

        'stock': e.stock,
      });
    }).toList();

    await prefs.setStringList('wishlist', data);
  }

  /// 📥 LOAD WISHLIST
  Future<void> loadWishlist() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getStringList('wishlist');

    if (data != null) {
      _items.clear();

      for (var item in data) {
        final decoded = jsonDecode(item);

        _items.add(
          Product(
            id: decoded['id'],

            title: decoded['title'],

            price: decoded['price'].toDouble(),

            image: decoded['image'],

            description: decoded['description'],

            category: decoded['category'],

            stock: decoded['stock'] ?? 0,

            isAsset: true,
          ),
        );
      }

      notifyListeners();
    }
  }
}
