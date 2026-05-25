import 'package:flutter/material.dart';
import 'admin_add_product_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(title: const Text("Admin Dashboard"), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// 🔥 HEADER
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.pink.shade300, Colors.pink.shade500],
                ),

                borderRadius: BorderRadius.circular(28),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: const [
                  Text(
                    "Glowify Admin 👑",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Kelola toko dan pantau penjualan",

                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            /// 🔥 STATISTIC
            Row(
              children: [
                Expanded(
                  child: buildCard(
                    Icons.shopping_bag,
                    "Produk",
                    "24",
                    Colors.orange,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: buildCard(
                    Icons.receipt_long,
                    "Order",
                    "120",
                    Colors.blue,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(
                  child: buildCard(Icons.people, "User", "86", Colors.green),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: buildCard(
                    Icons.attach_money,
                    "Revenue",
                    "12JT",
                    Colors.pink,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// 🔥 MENU TITLE
            const Text(
              "Menu Admin",

              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            /// 🔥 MENU
            buildMenu(context, Icons.add_box, "Tambah Produk", Colors.orange),

            buildMenu(context, Icons.edit, "Edit Produk", Colors.blue),

            buildMenu(context, Icons.delete, "Hapus Produk", Colors.red),

            buildMenu(
              context,
              Icons.receipt_long,
              "Kelola Order",
              Colors.green,
            ),

            buildMenu(context, Icons.people, "Kelola User", Colors.purple),

            const SizedBox(height: 30),

            /// 🔥 SALES
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(24),

                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 8),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    "Penjualan Minggu Ini 📈",

                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  buildBar("Senin", 0.7),
                  buildBar("Selasa", 0.5),
                  buildBar("Rabu", 0.9),
                  buildBar("Kamis", 0.6),
                  buildBar("Jumat", 1),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔥 CARD
  Widget buildCard(IconData icon, String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(22),

        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),

      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.15),

            child: Icon(icon, color: color),
          ),

          const SizedBox(height: 14),

          Text(
            value,

            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 6),

          Text(title, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  /// 🔥 MENU TILE
  Widget buildMenu(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),

      child: ListTile(
        onTap: () {
          /// 🔥 TAMBAH PRODUK
          if (title == "Tambah Produk") {
            Navigator.push(
              context,

              MaterialPageRoute(builder: (_) => const AdminAddProductScreen()),
            );
          } else {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("$title clicked 😄")));
          }
        },

        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),

          child: Icon(icon, color: color),
        ),

        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),

        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
      ),
    );
  }

  /// 🔥 BAR
  Widget buildBar(String day, double value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),

      child: Row(
        children: [
          SizedBox(width: 70, child: Text(day)),

          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),

              child: LinearProgressIndicator(
                value: value,

                minHeight: 14,

                backgroundColor: Colors.grey.shade300,

                valueColor: const AlwaysStoppedAnimation(Colors.pink),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
