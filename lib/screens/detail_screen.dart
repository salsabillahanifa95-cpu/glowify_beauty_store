import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/cart_provider.dart';

import 'checkout_screen.dart';

class DetailScreen extends StatelessWidget {
  final Product product;

  const DetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Detail Produk"),

        backgroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// 🔥 IMAGE
            Container(
              color: Colors.white,

              width: double.infinity,

              height: MediaQuery.of(context).size.height * 0.4,

              child: product.image.startsWith('http')
                  ? Image.network(
                      product.image,

                      fit: BoxFit.contain,

                      errorBuilder: (context, error, stackTrace) {
                        return const Center(child: Icon(Icons.image, size: 80));
                      },
                    )
                  : Image.asset(product.image, fit: BoxFit.contain),
            ),

            const SizedBox(height: 10),

            /// 🔥 DETAIL
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(16),

              decoration: const BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  /// 🔥 TITLE
                  Text(
                    product.title,

                    style: const TextStyle(
                      fontSize: 24,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// ⭐ RATING
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.orange, size: 18),

                      SizedBox(width: 4),

                      Text(
                        "4.9",

                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      SizedBox(width: 10),

                      Text("Terjual 1k+", style: TextStyle(color: Colors.grey)),
                    ],
                  ),

                  const SizedBox(height: 14),

                  /// 💰 PRICE
                  Text(
                    "Rp ${product.price.toInt()}",

                    style: const TextStyle(
                      fontSize: 26,

                      color: Colors.pink,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 18),

                  /// 🔥 INFO
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      _info("Stok", product.stock.toString()),

                      _info("Kategori", product.category),

                      _info("Brand", "Glowify"),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// 📝 DESKRIPSI
                  const Text(
                    "Deskripsi Produk",

                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    product.description,

                    style: TextStyle(color: Colors.grey.shade700, height: 1.5),
                  ),

                  const SizedBox(height: 30),

                  /// 🚚 ONGKIR
                  Container(
                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: Colors.pink.shade50,

                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: Row(
                      children: const [
                        Icon(Icons.local_shipping, color: Colors.pink),

                        SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            "Gratis ongkir untuk pembelian minimal Rp100.000 🚚",
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// 🛒 BUTTON
                  Row(
                    children: [
                      /// 🛒 KERANJANG
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            cart.add(product);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "${product.title} ditambahkan 🛒",
                                ),
                              ),
                            );
                          },

                          icon: const Icon(Icons.shopping_cart),

                          label: const Text("Keranjang"),
                        ),
                      ),

                      const SizedBox(width: 12),

                      /// ⚡ BELI SEKARANG
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            cart.add(product);

                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (_) => const CheckoutScreen(),
                              ),
                            );
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pink,

                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),

                          child: const Text("Beli Sekarang"),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔥 INFO BOX
  Widget _info(String title, String value) {
    return Column(
      children: [
        Text(title, style: const TextStyle(color: Colors.grey)),

        const SizedBox(height: 4),

        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
