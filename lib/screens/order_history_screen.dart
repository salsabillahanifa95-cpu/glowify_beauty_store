import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'order_status_screen.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  List orders = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadOrders();
  }

  /// 🔥 LOAD ORDER
  Future<void> loadOrders() async {
    final user = Supabase.instance.client.auth.currentUser;

    final data = await Supabase.instance.client
        .from('orders')
        .select()
        .eq('user_id', user!.id)
        .order('created_at', ascending: false);

    setState(() {
      orders = data;

      isLoading = false;
    });
  }

  /// 🎨 STATUS COLOR
  Color statusColor(String status) {
    if (status == "Diproses") {
      return Colors.orange;
    }

    if (status == "Dikirim") {
      return Colors.blue;
    }

    return Colors.green;
  }

  /// 🔥 STATUS ICON
  IconData statusIcon(String status) {
    if (status == "Diproses") {
      return Icons.access_time;
    }

    if (status == "Dikirim") {
      return Icons.local_shipping;
    }

    return Icons.check_circle;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(title: const Text("Riwayat Pesanan")),

      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.pink))
          : orders.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: const [
                  Icon(Icons.receipt_long, size: 90, color: Colors.grey),

                  SizedBox(height: 14),

                  Text(
                    "Belum ada pesanan 😢",

                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(14),

              itemCount: orders.length,

              itemBuilder: (context, i) {
                final o = orders[i];

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(24),

                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,

                        blurRadius: 10,

                        offset: Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(16),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        /// 🔥 TOP
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: statusColor(o['status']),

                              child: Icon(
                                statusIcon(o['status']),

                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    "Order #${o['id']}",

                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,

                                      fontSize: 17,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    o['status'],

                                    style: TextStyle(
                                      color: statusColor(o['status']),

                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        /// 📍 INFO
                        Row(
                          children: [
                            const Icon(Icons.person, size: 18),

                            const SizedBox(width: 8),

                            Expanded(child: Text(o['name'])),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Row(
                          children: [
                            const Icon(Icons.phone, size: 18),

                            const SizedBox(width: 8),

                            Text(o['phone']),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            const Icon(Icons.location_on, size: 18),

                            const SizedBox(width: 8),

                            Expanded(child: Text(o['address'])),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Row(
                          children: [
                            const Icon(Icons.local_shipping, size: 18),

                            const SizedBox(width: 8),

                            Text(o['shipping']),
                          ],
                        ),

                        const Divider(height: 28),

                        /// 💰 TOTAL
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            const Text(
                              "Total Pembayaran",

                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),

                            Text(
                              "Rp ${o['total'].toInt()}",

                              style: const TextStyle(
                                fontWeight: FontWeight.bold,

                                color: Colors.pink,

                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        /// 🔥 BUTTON
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,

                                    MaterialPageRoute(
                                      builder: (_) => const OrderStatusScreen(),
                                    ),
                                  );
                                },

                                icon: const Icon(Icons.location_on),

                                label: const Text("Lacak"),
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.pink,
                                ),

                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Fitur beli lagi coming soon 😄",
                                      ),
                                    ),
                                  );
                                },

                                icon: const Icon(Icons.shopping_cart),

                                label: const Text("Beli Lagi"),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
