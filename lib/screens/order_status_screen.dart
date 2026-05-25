import 'package:flutter/material.dart';

import 'review_screen.dart';
import 'tracking_screen.dart';

class OrderStatusScreen extends StatefulWidget {
  const OrderStatusScreen({super.key});

  @override
  State<OrderStatusScreen> createState() => _OrderStatusScreenState();
}

class _OrderStatusScreenState extends State<OrderStatusScreen> {
  int step = 0;

  @override
  void initState() {
    super.initState();

    startTracking();
  }

  /// 🚚 TRACKING
  void startTracking() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    setState(() {
      step = 1;
    });

    await Future.delayed(const Duration(seconds: 4));

    if (!mounted) return;

    setState(() {
      step = 2;
    });
  }

  /// 🔥 STEP UI
  Widget buildStep(String text, int index, IconData icon) {
    bool active = step >= index;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),

              width: 34,
              height: 34,

              decoration: BoxDecoration(
                color: active ? Colors.green : Colors.grey.shade300,

                shape: BoxShape.circle,
              ),

              child: Icon(icon, color: Colors.white, size: 18),
            ),

            if (index != 2)
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),

                width: 4,
                height: 60,

                color: step > index ? Colors.green : Colors.grey.shade300,
              ),
          ],
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 4),

            child: Text(
              text,

              style: TextStyle(
                fontSize: 17,

                fontWeight: active ? FontWeight.bold : FontWeight.normal,

                color: active ? Colors.black : Colors.grey,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// 🔥 STATUS TAB
  Widget statusTab(String text, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),

      decoration: BoxDecoration(
        color: active ? Colors.pink : Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: Colors.pink),
      ),

      child: Text(
        text,

        style: TextStyle(
          color: active ? Colors.white : Colors.pink,

          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(title: const Text("Status Pesanan")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// 🔥 TAB
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,

              child: Row(
                children: [
                  statusTab("Diproses", step == 0),

                  const SizedBox(width: 10),

                  statusTab("Dikirim", step == 1),

                  const SizedBox(width: 10),

                  statusTab("Selesai", step == 2),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 🎉 STATUS CARD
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
                children: [
                  CircleAvatar(
                    radius: 40,

                    backgroundColor: Colors.pink.shade100,

                    child: Icon(
                      step == 2 ? Icons.check_circle : Icons.local_shipping,

                      size: 45,

                      color: Colors.pink,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    step == 0
                        ? "Pesanan Sedang Diproses 📦"
                        : step == 1
                        ? "Pesanan Sedang Dikirim 🚚"
                        : "Pesanan Sampai 🎉",

                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      fontSize: 22,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    step == 2
                        ? "Pesanan telah diterima"
                        : "Estimasi tiba 2-3 hari",

                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 🔥 BUTTON
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const TrackingScreen(),
                        ),
                      );
                    },

                    icon: const Icon(Icons.location_on),

                    label: const Text("Lacak"),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Kurir sedang offline 😄"),
                        ),
                      );
                    },

                    icon: const Icon(Icons.chat),

                    label: const Text("Chat Kurir"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            if (step == 2)
              SizedBox(
                width: double.infinity,

                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,

                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),

                  onPressed: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(builder: (_) => const ReviewScreen()),
                    );
                  },

                  icon: const Icon(Icons.star),

                  label: const Text("Beri Penilaian"),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
