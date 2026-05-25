import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';

import '../providers/cart_provider.dart';
import '../providers/wishlist_provider.dart';

import '../services/product_service.dart';

import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> products = [];

  List<Product> filtered = [];

  bool isLoading = true;

  String selectedCategory = "All";

  final TextEditingController search = TextEditingController();

  @override
  void initState() {
    super.initState();

    loadProducts();
  }

  /// 🔥 LOAD PRODUCT
  Future<void> loadProducts() async {
    try {
      final data = await ProductService.getProducts();

      setState(() {
        products = data;

        filtered = data;

        isLoading = false;
      });
    } catch (e) {
      debugPrint("ERROR PRODUCT: $e");

      setState(() {
        isLoading = false;
      });
    }
  }

  /// 🔍 SEARCH
  void doSearch(String keyword) {
    setState(() {
      filtered = products.where((p) {
        final matchSearch = p.title.toLowerCase().contains(
          keyword.toLowerCase(),
        );

        final matchCategory = selectedCategory == "All"
            ? true
            : p.category.toLowerCase() == selectedCategory.toLowerCase();

        return matchSearch && matchCategory;
      }).toList();
    });
  }

  /// 🏷️ FILTER CATEGORY
  void filterCategory(String category) {
    setState(() {
      selectedCategory = category;

      filtered = products.where((p) {
        final matchCategory = category == "All"
            ? true
            : p.category.toLowerCase() == category.toLowerCase();

        return matchCategory;
      }).toList();
    });
  }

  /// 🔥 CATEGORY BUTTON
  Widget buildCategory(String title) {
    final active = selectedCategory == title;

    return GestureDetector(
      onTap: () {
        filterCategory(title);
      },

      child: Container(
        margin: const EdgeInsets.only(right: 10),

        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),

        decoration: BoxDecoration(
          color: active ? Colors.pink : Colors.white,

          borderRadius: BorderRadius.circular(20),
        ),

        child: Text(
          title,

          style: TextStyle(
            color: active ? Colors.white : Colors.black,

            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    final wishlist = Provider.of<WishlistProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F9),

      appBar: AppBar(
        backgroundColor: Colors.white,

        elevation: 0,

        automaticallyImplyLeading: false,

        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),

          decoration: BoxDecoration(
            color: Colors.grey.shade100,

            borderRadius: BorderRadius.circular(20),
          ),

          child: TextField(
            controller: search,

            onChanged: doSearch,

            decoration: const InputDecoration(
              border: InputBorder.none,

              hintText: "Cari produk makeup...",

              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/wishlist');
            },

            icon: const Icon(Icons.favorite, color: Colors.pink),
          ),

          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/cart');
            },

            icon: const Icon(Icons.shopping_cart, color: Colors.pink),
          ),

          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },

            icon: const Icon(Icons.person, color: Colors.pink),
          ),
        ],
      ),

      body: Column(
        children: [
          /// 🏷️ CATEGORY
          Container(
            width: double.infinity,

            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),

            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,

              child: Row(
                children: [
                  buildCategory("All"),

                  buildCategory("Lipstick"),

                  buildCategory("Skintint"),

                  buildCategory("Maskara"),

                  buildCategory("Blush"),
                ],
              ),
            ),
          ),

          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : filtered.isEmpty
                ? const Center(child: Text("Produk belum tersedia 😭"))
                : GridView.builder(
                    padding: const EdgeInsets.all(12),

                    itemCount: filtered.length,

                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,

                          childAspectRatio: 0.66,

                          crossAxisSpacing: 12,

                          mainAxisSpacing: 12,
                        ),

                    itemBuilder: (context, index) {
                      final p = filtered[index];

                      final isFav = wishlist.isFavorite(p);

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (_) => DetailScreen(product: p),
                            ),
                          );
                        },

                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,

                            borderRadius: BorderRadius.circular(22),

                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black12,

                                blurRadius: 10,

                                offset: Offset(0, 4),
                              ),
                            ],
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
                                        top: Radius.circular(22),
                                      ),

                                      child: Container(
                                        width: double.infinity,

                                        color: Colors.white,

                                        child: p.image.startsWith('http')
                                            ? Image.network(
                                                p.image,

                                                fit: BoxFit.contain,

                                                errorBuilder:
                                                    (
                                                      context,
                                                      error,
                                                      stackTrace,
                                                    ) {
                                                      return const Center(
                                                        child: Icon(
                                                          Icons.image,
                                                          size: 70,
                                                        ),
                                                      );
                                                    },
                                              )
                                            : Image.asset(
                                                p.image,

                                                fit: BoxFit.contain,

                                                errorBuilder:
                                                    (
                                                      context,
                                                      error,
                                                      stackTrace,
                                                    ) {
                                                      return const Center(
                                                        child: Icon(
                                                          Icons.image,
                                                          size: 70,
                                                        ),
                                                      );
                                                    },
                                              ),
                                      ),
                                    ),

                                    /// ❤️ WISHLIST
                                    Positioned(
                                      top: 10,

                                      right: 10,

                                      child: CircleAvatar(
                                        radius: 18,

                                        backgroundColor: Colors.white,

                                        child: IconButton(
                                          padding: EdgeInsets.zero,

                                          onPressed: () {
                                            wishlist.toggle(p);
                                          },

                                          icon: Icon(
                                            isFav
                                                ? Icons.favorite
                                                : Icons.favorite_border,

                                            color: Colors.pink,

                                            size: 20,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.all(10),

                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Text(
                                      p.title,

                                      maxLines: 1,

                                      overflow: TextOverflow.ellipsis,

                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,

                                        fontSize: 15,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      p.category,

                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    /// 💰 PRICE
                                    Text(
                                      "Rp ${p.price.toInt()}",

                                      style: const TextStyle(
                                        color: Colors.pink,

                                        fontWeight: FontWeight.bold,

                                        fontSize: 16,
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    /// 🛒 BUTTON
                                    SizedBox(
                                      width: double.infinity,

                                      child: ElevatedButton.icon(
                                        onPressed: () {
                                          cart.add(p);

                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                "${p.title} ditambahkan 🛒",
                                              ),
                                            ),
                                          );
                                        },

                                        icon: const Icon(Icons.shopping_cart),

                                        label: const Text("Tambah"),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
