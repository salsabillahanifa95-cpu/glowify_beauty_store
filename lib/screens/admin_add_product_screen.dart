import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AdminAddProductScreen extends StatefulWidget {
  const AdminAddProductScreen({super.key});

  @override
  State<AdminAddProductScreen> createState() => _AdminAddProductScreenState();
}

class _AdminAddProductScreenState extends State<AdminAddProductScreen> {
  final title = TextEditingController();

  final price = TextEditingController();

  final image = TextEditingController();

  final description = TextEditingController();

  final category = TextEditingController();

  final stock = TextEditingController();

  bool isLoading = false;

  /// 🔥 ADD PRODUCT
  Future<void> addProduct() async {
    setState(() {
      isLoading = true;
    });

    await Supabase.instance.client.from('products').insert({
      "title": title.text,

      "price": int.parse(price.text),

      "image": image.text,

      "description": description.text,

      "category": category.text,

      "stock": int.parse(stock.text),
    });

    setState(() {
      isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Produk berhasil ditambahkan 😄")),
    );

    Navigator.pop(context);
  }

  Widget buildField(String hint, TextEditingController c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),

      child: TextField(
        controller: c,

        decoration: InputDecoration(
          hintText: hint,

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
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(title: const Text("Tambah Produk")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            buildField("Nama Produk", title),

            buildField("Harga", price),

            buildField("Image URL", image),

            buildField("Deskripsi", description),

            buildField("Kategori", category),

            buildField("Stock", stock),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,

                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),

                onPressed: isLoading ? null : addProduct,

                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Tambah Produk"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
