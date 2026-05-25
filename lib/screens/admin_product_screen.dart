import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/supabase_service.dart';

class AdminProductScreen extends StatefulWidget {
  const AdminProductScreen({super.key});

  @override
  State<AdminProductScreen> createState() => _AdminProductScreenState();
}

class _AdminProductScreenState extends State<AdminProductScreen> {
  List<Map<String, dynamic>> products = [];

  List<Map<String, dynamic>> filteredProducts = [];

  final search = TextEditingController();

  bool isLoading = true;

  final categories = ["Lipstick", "Skintint", "Blush", "Maskara"];

  File? selectedImage;

  Uint8List? webImage;

  @override
  void initState() {
    super.initState();

    fetchProducts();
  }

  /// 🔥 FETCH PRODUCT
  Future fetchProducts() async {
    try {
      final data = await SupabaseService.getProducts();

      setState(() {
        products = List<Map<String, dynamic>>.from(data);

        filteredProducts = List<Map<String, dynamic>>.from(data);

        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  /// 🔍 SEARCH
  void searchProduct(String value) {
    if (value.trim().isEmpty) {
      setState(() {
        filteredProducts = List<Map<String, dynamic>>.from(products);
      });

      return;
    }

    setState(() {
      filteredProducts = products.where((p) {
        final title = p['title'].toString().toLowerCase();

        return title.contains(value.toLowerCase());
      }).toList();
    });
  }

  /// 🔥 FORM
  void showForm({Map? product}) {
    final title = TextEditingController(text: product?['title'] ?? '');

    final price = TextEditingController(
      text: product != null ? product['price'].toString() : '',
    );

    final desc = TextEditingController(text: product?['description'] ?? '');

    final stock = TextEditingController(
      text: product != null ? product['stock']?.toString() ?? '10' : '10',
    );

    String category = product?['category'] ?? "Lipstick";

    selectedImage = null;

    webImage = null;

    showModalBottomSheet(
      context: context,

      isScrollControlled: true,

      backgroundColor: Colors.transparent,

      builder: (_) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),

              decoration: const BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),

              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,

                  children: [
                    Container(
                      width: 60,

                      height: 6,

                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,

                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      product == null ? "Tambah Produk" : "Edit Produk",

                      style: const TextStyle(
                        fontSize: 24,

                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 24),

                    /// 🔥 IMAGE
                    GestureDetector(
                      onTap: () async {
                        final picker = ImagePicker();

                        final picked = await picker.pickImage(
                          source: ImageSource.gallery,
                        );

                        if (picked != null) {
                          if (kIsWeb) {
                            webImage = await picked.readAsBytes();
                          } else {
                            selectedImage = File(picked.path);
                          }

                          setModalState(() {});
                        }
                      },

                      child: Container(
                        width: 140,

                        height: 140,

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),

                          color: Colors.grey.shade100,
                        ),

                        child: kIsWeb && webImage != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(20),

                                child: Image.memory(
                                  webImage!,

                                  fit: BoxFit.cover,
                                ),
                              )
                            : selectedImage != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(20),

                                child: Image.file(
                                  selectedImage!,

                                  fit: BoxFit.cover,
                                ),
                              )
                            : product?['image'] == null
                            ? const Icon(Icons.image, size: 50)
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(20),

                                child: Image.network(
                                  product!['image'],

                                  fit: BoxFit.contain,

                                  errorBuilder: (_, __, ___) {
                                    return const Icon(
                                      Icons.broken_image,

                                      size: 50,
                                    );
                                  },
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      controller: title,

                      decoration: InputDecoration(
                        labelText: "Nama Produk",

                        prefixIcon: const Icon(Icons.inventory),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    TextField(
                      controller: price,

                      keyboardType: TextInputType.number,

                      decoration: InputDecoration(
                        labelText: "Harga",

                        prefixIcon: const Icon(Icons.attach_money),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    TextField(
                      controller: stock,

                      keyboardType: TextInputType.number,

                      decoration: InputDecoration(
                        labelText: "Stock",

                        prefixIcon: const Icon(Icons.inventory_2),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    DropdownButtonFormField(
                      value: category,

                      decoration: InputDecoration(
                        labelText: "Kategori",

                        prefixIcon: const Icon(Icons.category),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),

                      items: categories.map((e) {
                        return DropdownMenuItem(value: e, child: Text(e));
                      }).toList(),

                      onChanged: (val) {
                        setModalState(() {
                          category = val!;
                        });
                      },
                    ),

                    const SizedBox(height: 16),

                    TextField(
                      controller: desc,

                      maxLines: 4,

                      decoration: InputDecoration(
                        labelText: "Deskripsi",

                        prefixIcon: const Icon(Icons.description),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink,

                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),

                        onPressed: () async {
                          Navigator.pop(context);
                        },

                        child: Text(
                          product == null ? "Tambah Produk" : "Update Produk",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      appBar: AppBar(
        elevation: 0,

        backgroundColor: Colors.white,

        foregroundColor: Colors.black,

        title: const Text("Kelola Produk"),
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.pink,

        onPressed: () {
          showForm();
        },

        icon: const Icon(Icons.add),

        label: const Text("Tambah"),
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),

                  child: TextField(
                    controller: search,

                    onChanged: searchProduct,

                    decoration: InputDecoration(
                      hintText: "Cari produk...",

                      prefixIcon: const Icon(Icons.search),

                      filled: true,

                      fillColor: Colors.white,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),

                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: filteredProducts.isEmpty
                      ? const Center(child: Text("Belum ada produk 😄"))
                      : GridView.builder(
                          padding: const EdgeInsets.all(20),

                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,

                                crossAxisSpacing: 20,

                                mainAxisSpacing: 20,

                                childAspectRatio: 0.60,
                              ),

                          itemCount: filteredProducts.length,

                          itemBuilder: (context, i) {
                            final p = filteredProducts[i];

                            return Container(
                              decoration: BoxDecoration(
                                color: Colors.white,

                                borderRadius: BorderRadius.circular(24),

                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black12,

                                    blurRadius: 8,
                                  ),
                                ],
                              ),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(24),
                                      ),

                                      child: Image.network(
                                        p['image'],

                                        width: double.infinity,

                                        fit: BoxFit.contain,

                                        errorBuilder: (_, __, ___) {
                                          return const Icon(
                                            Icons.broken_image,

                                            size: 50,
                                          );
                                        },
                                      ),
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.all(14),

                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,

                                      children: [
                                        Text(
                                          p['title'],

                                          maxLines: 2,

                                          overflow: TextOverflow.ellipsis,

                                          style: const TextStyle(
                                            fontSize: 16,

                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 6),

                                        Text(
                                          "Rp ${p['price']}",

                                          style: const TextStyle(
                                            color: Colors.pink,

                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 10),

                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,

                                          children: [
                                            IconButton(
                                              onPressed: () {
                                                showForm(product: p);
                                              },

                                              icon: const Icon(
                                                Icons.edit,

                                                color: Colors.orange,
                                              ),
                                            ),

                                            IconButton(
                                              onPressed: () async {
                                                final confirm = await showDialog(
                                                  context: context,

                                                  builder: (_) => AlertDialog(
                                                    title: const Text(
                                                      "Hapus Produk",
                                                    ),

                                                    content: const Text(
                                                      "Yakin ingin menghapus produk ini?",
                                                    ),

                                                    actions: [
                                                      TextButton(
                                                        onPressed: () {
                                                          Navigator.pop(
                                                            context,
                                                            false,
                                                          );
                                                        },

                                                        child: const Text(
                                                          "Batal",
                                                        ),
                                                      ),

                                                      ElevatedButton(
                                                        style:
                                                            ElevatedButton.styleFrom(
                                                              backgroundColor:
                                                                  Colors.red,
                                                            ),

                                                        onPressed: () {
                                                          Navigator.pop(
                                                            context,
                                                            true,
                                                          );
                                                        },

                                                        child: const Text(
                                                          "Hapus",
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );

                                                if (confirm == true) {
                                                  await SupabaseService.deleteProduct(
                                                    p['id'],
                                                  );

                                                  await fetchProducts();

                                                  if (mounted) {
                                                    ScaffoldMessenger.of(
                                                      context,
                                                    ).showSnackBar(
                                                      const SnackBar(
                                                        content: Text(
                                                          "Produk berhasil dihapus 😄",
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                }
                                              },

                                              icon: const Icon(
                                                Icons.delete,

                                                color: Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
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
