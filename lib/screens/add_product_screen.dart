import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/supabase_service.dart';

class AddProductScreen extends StatefulWidget {
  final Product? product;

  const AddProductScreen({super.key, this.product});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  /// 🔥 CONTROLLER
  late TextEditingController title;

  late TextEditingController price;

  late TextEditingController image;

  late TextEditingController desc;

  late TextEditingController stock;

  /// 🏷️ CATEGORY
  String category = "Lipstick";

  /// 🔥 LOADING
  bool isLoading = false;

  /// 🔥 CATEGORY LIST
  final categories = ["Lipstick", "Skintint", "Blush", "Maskara", "Skincare"];

  @override
  void initState() {
    super.initState();

    title = TextEditingController(text: widget.product?.title ?? '');

    price = TextEditingController(
      text: widget.product != null ? widget.product!.price.toString() : '',
    );

    image = TextEditingController(text: widget.product?.image ?? '');

    desc = TextEditingController(text: widget.product?.description ?? '');

    stock = TextEditingController(
      text: widget.product != null ? widget.product!.stock.toString() : '10',
    );

    category = widget.product?.category ?? "Lipstick";
  }

  @override
  void dispose() {
    title.dispose();

    price.dispose();

    image.dispose();

    desc.dispose();

    stock.dispose();

    super.dispose();
  }

  /// 🔥 SAVE PRODUCT
  Future<void> saveProduct() async {
    try {
      /// VALIDASI
      if (title.text.isEmpty ||
          price.text.isEmpty ||
          image.text.isEmpty ||
          desc.text.isEmpty ||
          stock.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Semua field wajib diisi 😄")),
        );

        return;
      }

      setState(() {
        isLoading = true;
      });

      final productPrice = double.tryParse(price.text) ?? 0;

      final productStock = int.tryParse(stock.text) ?? 0;

      /// 🔥 ADD PRODUCT
      if (widget.product == null) {
        await SupabaseService.addProduct(
          title: title.text,

          price: productPrice,

          image: image.text,

          description: desc.text,

          category: category,

          stock: productStock,
        );
      }
      /// 🔥 UPDATE PRODUCT
      else {
        await SupabaseService.updateProduct(
          id: widget.product!.id,

          title: title.text,

          price: productPrice,

          image: image.text,

          description: desc.text,

          category: category,

          stock: productStock,
        );
      }

      if (!mounted) return;

      Navigator.pop(context, true);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,

          content: Text(
            widget.product == null
                ? "Produk berhasil ditambahkan 🎉"
                : "Produk berhasil diupdate 🎉",
          ),
        ),
      );
    } catch (e) {
      debugPrint(e.toString());

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text("Error: $e")),
      );
    }

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  /// 🔥 INPUT
  Widget input({
    required TextEditingController controller,

    required String hint,

    required IconData icon,

    int maxLines = 1,

    TextInputType keyboard = TextInputType.text,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      child: TextField(
        controller: controller,

        maxLines: maxLines,

        keyboardType: keyboard,

        decoration: InputDecoration(
          hintText: hint,

          prefixIcon: Icon(icon),

          filled: true,

          fillColor: Colors.white,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),

            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),

      appBar: AppBar(
        backgroundColor: Colors.white,

        elevation: 0,

        centerTitle: true,

        title: Text(
          widget.product == null ? "Tambah Produk" : "Edit Produk",

          style: const TextStyle(
            color: Colors.black,

            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              /// 🔥 HEADER
              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(24),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xffFF4D8D), Color(0xffFF6EC7)],
                  ),

                  borderRadius: BorderRadius.circular(26),
                ),

                child: Column(
                  children: [
                    const Icon(Icons.inventory, color: Colors.white, size: 60),

                    const SizedBox(height: 12),

                    Text(
                      widget.product == null
                          ? "Tambah Produk Baru 💄"
                          : "Edit Produk 💄",

                      style: const TextStyle(
                        color: Colors.white,

                        fontSize: 22,

                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// 🔥 PREVIEW IMAGE
              Container(
                width: 140,

                height: 140,

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),
                ),

                child: image.text.isEmpty
                    ? const Icon(Icons.image, size: 50, color: Colors.grey)
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(20),

                        child: image.text.contains('http')
                            ? Image.network(
                                image.text,

                                fit: BoxFit.cover,

                                errorBuilder: (_, __, ___) {
                                  return const Icon(
                                    Icons.broken_image,

                                    size: 50,
                                  );
                                },
                              )
                            : Image.asset(image.text, fit: BoxFit.cover),
                      ),
              ),

              const SizedBox(height: 24),

              /// 🔥 NAMA
              input(
                controller: title,

                hint: "Nama Produk",

                icon: Icons.shopping_bag,
              ),

              /// 🔥 HARGA
              input(
                controller: price,

                hint: "Harga",

                icon: Icons.attach_money,

                keyboard: TextInputType.number,
              ),

              /// 🔥 STOCK
              input(
                controller: stock,

                hint: "Stock",

                icon: Icons.inventory,

                keyboard: TextInputType.number,
              ),

              /// 🔥 CATEGORY
              Container(
                margin: const EdgeInsets.only(bottom: 16),

                padding: const EdgeInsets.symmetric(horizontal: 16),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(18),
                ),

                child: DropdownButtonHideUnderline(
                  child: DropdownButton(
                    value: category,

                    isExpanded: true,

                    items: categories.map((e) {
                      return DropdownMenuItem(value: e, child: Text(e));
                    }).toList(),

                    onChanged: (val) {
                      setState(() {
                        category = val!;
                      });
                    },
                  ),
                ),
              ),

              /// 🔥 IMAGE
              input(
                controller: image,

                hint: "assets/images/lipstik.png",

                icon: Icons.image,
              ),

              /// 🔥 DESCRIPTION
              input(
                controller: desc,

                hint: "Deskripsi Produk",

                icon: Icons.description,

                maxLines: 4,
              ),

              const SizedBox(height: 20),

              /// 🔥 BUTTON
              SizedBox(
                width: double.infinity,

                height: 56,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),

                  onPressed: isLoading ? null : saveProduct,

                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                          widget.product == null
                              ? "Tambah Produk"
                              : "Update Produk",

                          style: const TextStyle(
                            fontSize: 16,

                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
