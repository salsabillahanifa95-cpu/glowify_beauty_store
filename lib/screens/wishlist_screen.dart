import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/wishlist_provider.dart';
import '../providers/cart_provider.dart';

import '../widgets/product_card.dart';

import 'detail_screen.dart';

class WishlistScreen extends StatelessWidget {
  WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistProvider>(context);

    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(title: const Text("Wishlist ❤️")),

      body: wishlist.items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: const [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey),

                  SizedBox(height: 12),

                  Text(
                    "Wishlist masih kosong 😢",

                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 6),

                  Text(
                    "Tambahkan produk favoritmu sekarang ✨",

                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(10),

              itemCount: wishlist.items.length,

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,

                childAspectRatio: 0.72,

                crossAxisSpacing: 8,

                mainAxisSpacing: 8,
              ),

              itemBuilder: (context, index) {
                final p = wishlist.items[index];

                return ProductCard(
                  product: p,

                  /// 🔥 DETAIL
                  onTap: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) => DetailScreen(product: p),
                      ),
                    );
                  },

                  /// 🛒 ADD CART
                  onAdd: () {
                    cart.add(p);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${p.title} ditambahkan ke keranjang 🛒"),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
