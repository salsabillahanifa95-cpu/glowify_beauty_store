import 'package:flutter/material.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  int step = 1;

  @override
  void initState() {
    super.initState();

    fakeTracking();
  }

  /// 🚚 TRACKING PALSU
  void fakeTracking() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    setState(() {
      step = 2;
    });

    await Future.delayed(const Duration(seconds: 4));

    if (!mounted) return;

    setState(() {
      step = 3;
    });
  }

  /// 🔥 TIMELINE
  Widget buildTracking(String title, String desc, String time, int index) {
    final active = step >= index;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),

              width: 28,
              height: 28,

              decoration: BoxDecoration(
                color: active ? Colors.green : Colors.grey.shade300,

                shape: BoxShape.circle,
              ),

              child: const Icon(Icons.check, color: Colors.white, size: 16),
            ),

            if (index != 3)
              Container(
                width: 4,
                height: 70,

                color: step > index ? Colors.green : Colors.grey.shade300,
              ),
          ],
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: TextStyle(
                    fontWeight: active ? FontWeight.bold : FontWeight.normal,

                    fontSize: 16,

                    color: active ? Colors.black : Colors.grey,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  desc,

                  style: TextStyle(
                    color: active ? Colors.black87 : Colors.grey,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  time,

                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(title: const Text("Lacak Pesanan")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// 🚚 STATUS CARD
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

                    backgroundColor: Colors.green.shade100,

                    child: const Icon(
                      Icons.local_shipping,

                      size: 45,

                      color: Colors.green,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    step == 1
                        ? "Pesanan Sedang Dikemas 📦"
                        : step == 2
                        ? "Kurir Sedang Mengantar 🚚"
                        : "Pesanan Sudah Sampai 🎉",

                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      fontSize: 22,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Estimasi tiba 2 - 3 hari",

                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 📦 INFO PACKAGE
            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: const [
                  Text(
                    "Informasi Pengiriman",

                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                  ),

                  SizedBox(height: 14),

                  Row(
                    children: [
                      Icon(Icons.receipt_long, color: Colors.pink),

                      SizedBox(width: 10),

                      Text("Resi: SPX123456789"),
                    ],
                  ),

                  SizedBox(height: 12),

                  Row(
                    children: [
                      Icon(Icons.person, color: Colors.blue),

                      SizedBox(width: 10),

                      Text("Kurir: Shopee Express"),
                    ],
                  ),

                  SizedBox(height: 12),

                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.red),

                      SizedBox(width: 10),

                      Expanded(
                        child: Text("Alamat: Jakarta Selatan, Indonesia"),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// 🔥 TIMELINE TITLE
            const Text(
              "Timeline Pengiriman",

              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            /// 🔥 TIMELINE
            buildTracking(
              "Pesanan Dibuat",
              "Pesanan berhasil dibuat",
              "12 Mei 2026 • 10:00",
              0,
            ),

            buildTracking(
              "Pesanan Dikemas",
              "Penjual sedang mengemas pesanan",
              "12 Mei 2026 • 13:00",
              1,
            ),

            buildTracking(
              "Sedang Dikirim",
              "Kurir sedang menuju alamat kamu",
              "13 Mei 2026 • 09:00",
              2,
            ),

            buildTracking(
              "Pesanan Sampai",
              "Pesanan telah diterima",
              "13 Mei 2026 • 15:00",
              3,
            ),

            const SizedBox(height: 30),

            /// 🔥 BUTTONS
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},

                    icon: const Icon(Icons.chat),

                    label: const Text("Chat Kurir"),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,

                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),

                    onPressed: () {
                      Navigator.pop(context);
                    },

                    icon: const Icon(Icons.home),

                    label: const Text("Kembali"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
