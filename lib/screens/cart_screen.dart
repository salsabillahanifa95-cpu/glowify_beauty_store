import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.white,

        elevation: 0,

        title: Text("Keranjang Saya (${cartProvider.totalItems})"),
      ),

      body: cartProvider.cart.isEmpty
          ? const Center(child: Text("Keranjang kosong 🛒"))
          : Column(
              children: [
                /// 🔥 LIST PRODUK
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),

                    itemCount: cartProvider.cart.length,

                    itemBuilder: (context, index) {
                      final item = cartProvider.cart[index];

                      final p = item.product;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 14),

                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(20),

                          boxShadow: const [
                            BoxShadow(color: Colors.black12, blurRadius: 6),
                          ],
                        ),

                        child: Row(
                          children: [
                            /// 🔥 IMAGE
                            SizedBox(
                              width: 85,

                              height: 85,

                              child: p.image.startsWith('http')
                                  ? Image.network(
                                      p.image,

                                      fit: BoxFit.contain,

                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return const Icon(Icons.image);
                                          },
                                    )
                                  : Image.asset(
                                      p.image,

                                      fit: BoxFit.contain,

                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return const Icon(Icons.image);
                                          },
                                    ),
                            ),

                            const SizedBox(width: 12),

                            /// 🔥 INFO
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    p.title,

                                    maxLines: 2,

                                    overflow: TextOverflow.ellipsis,

                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,

                                      fontSize: 16,
                                    ),
                                  ),

                                  const SizedBox(height: 6),

                                  Text(
                                    p.category,

                                    style: const TextStyle(color: Colors.grey),
                                  ),

                                  const SizedBox(height: 8),

                                  Text(
                                    "Rp ${p.price.toInt()}",

                                    style: const TextStyle(
                                      color: Colors.pink,

                                      fontWeight: FontWeight.bold,

                                      fontSize: 18,
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  /// 🔥 QTY
                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          cartProvider.decreaseQty(p);
                                        },

                                        icon: const Icon(
                                          Icons.remove_circle_outline,
                                        ),
                                      ),

                                      Text(
                                        item.qty.toString(),

                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,

                                          fontSize: 16,
                                        ),
                                      ),

                                      IconButton(
                                        onPressed: () {
                                          cartProvider.increaseQty(p);
                                        },

                                        icon: const Icon(
                                          Icons.add_circle_outline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            /// 🗑️ DELETE
                            IconButton(
                              onPressed: () {
                                cartProvider.remove(p);
                              },

                              icon: const Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                /// 🔥 TOTAL
                Container(
                  padding: const EdgeInsets.all(16),

                  decoration: const BoxDecoration(
                    color: Colors.white,

                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 5),
                    ],
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Text(
                        "Total: Rp ${cartProvider.totalPrice.toInt()}",

                        style: const TextStyle(
                          fontWeight: FontWeight.bold,

                          fontSize: 18,
                        ),
                      ),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink,
                        ),

                        onPressed: () {
                          Navigator.pushNamed(context, '/checkout');
                        },

                        child: const Text("Checkout"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
