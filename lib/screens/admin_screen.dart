import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'admin_product_screen.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      appBar: AppBar(
        backgroundColor: Colors.white,

        elevation: 0,

        title: const Text(
          "Admin Dashboard",

          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),

        actions: [
          /// 🚪 LOGOUT
          IconButton(
            onPressed: () async {
              await Supabase.instance.client.auth.signOut();

              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },

            icon: const Icon(Icons.logout, color: Colors.red),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// 🔥 HEADER
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xffFF4D8D), Color(0xffFF6EC7)],
                ),

                borderRadius: BorderRadius.circular(24),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: const [
                  Icon(
                    Icons.admin_panel_settings,

                    color: Colors.white,

                    size: 50,
                  ),

                  SizedBox(height: 16),

                  Text(
                    "Welcome Admin 👑",

                    style: TextStyle(
                      color: Colors.white,

                      fontSize: 24,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Kelola produk toko dengan mudah 😄",

                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Menu Admin",

              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            /// 📦 KELOLA PRODUK
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,

                  MaterialPageRoute(builder: (_) => const AdminProductScreen()),
                );
              },

              child: Container(
                width: double.infinity,

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),

                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 8),
                  ],
                ),

                child: Row(
                  children: const [
                    CircleAvatar(
                      radius: 28,

                      backgroundColor: Colors.pink,

                      child: Icon(
                        Icons.inventory,

                        color: Colors.white,

                        size: 28,
                      ),
                    ),

                    SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Kelola Produk",

                            style: TextStyle(
                              fontSize: 18,

                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 4),

                          Text("Tambah, edit & hapus produk"),
                        ],
                      ),
                    ),

                    Icon(Icons.arrow_forward_ios),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
