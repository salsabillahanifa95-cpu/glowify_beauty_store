import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/wishlist_provider.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  final VoidCallback onTap;

  final VoidCallback onAdd;

  final bool isAdmin;

  final VoidCallback? onEdit;

  final VoidCallback? onDelete;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onAdd,
    this.isAdmin = false,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistProvider>(context);

    final isFav = wishlist.isFavorite(product);

    return GestureDetector(
      onTap: onTap,

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(20),

          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// 🔥 IMAGE
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),

                    child: SizedBox(
                      width: double.infinity,

                      child: product.image.startsWith('http')
                          ? Image.network(
                              product.image,

                              fit: BoxFit.cover,

                              errorBuilder: (context, error, stackTrace) {
                                return const Center(
                                  child: Icon(Icons.image, size: 60),
                                );
                              },
                            )
                          : Image.asset(product.image, fit: BoxFit.cover),
                    ),
                  ),

                  /// ❤️ FAVORITE
                  Positioned(
                    top: 8,
                    right: 8,

                    child: CircleAvatar(
                      backgroundColor: Colors.white,

                      child: IconButton(
                        onPressed: () {
                          wishlist.toggle(product);
                        },

                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,

                          color: Colors.pink,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// 🔥 INFO
            Padding(
              padding: const EdgeInsets.all(10),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  /// 📝 TITLE
                  Text(
                    product.title,

                    maxLines: 1,

                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 4),

                  /// 🏷️ CATEGORY
                  Text(
                    product.category,

                    style: const TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 6),

                  /// 💰 PRICE
                  Text(
                    "Rp ${product.price.toInt()}",

                    style: const TextStyle(
                      color: Colors.pink,

                      fontWeight: FontWeight.bold,

                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// 🛒 BUTTON USER
                  if (!isAdmin)
                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(
                        onPressed: onAdd,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink,
                        ),

                        child: const Text("Tambah"),
                      ),
                    ),

                  /// 🔥 BUTTON ADMIN
                  if (isAdmin)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        IconButton(
                          onPressed: onEdit,

                          icon: const Icon(Icons.edit, color: Colors.orange),
                        ),

                        IconButton(
                          onPressed: onDelete,

                          icon: const Icon(Icons.delete, color: Colors.red),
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
}
