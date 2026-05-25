import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../providers/cart_provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  /// 🚚 SHIPPING
  String shipping = "Reguler";

  /// 🎟️ DISKON
  double diskon = 0;

  /// 🎫 VOUCHER
  String selectedVoucher = "Tidak Ada";

  /// 🔥 LOADING
  bool isLoading = false;

  /// 🎟️ LIST VOUCHER
  final vouchers = [
    {"title": "Pengguna Baru", "desc": "Diskon 20%", "value": 0.2},

    {"title": "Hemat 10", "desc": "Diskon 10%", "value": 0.1},

    {"title": "Gratis Ongkir", "desc": "Potongan Rp10.000", "value": 10000},
  ];

  /// 🔥 CONTROLLER
  final namaController = TextEditingController();

  final hpController = TextEditingController();

  final alamatController = TextEditingController();

  final catatanController = TextEditingController();

  @override
  void initState() {
    super.initState();

    loadProfile();
  }

  /// 🔥 LOAD PROFILE
  Future<void> loadProfile() async {
    try {
      final user = Supabase.instance.client.auth.currentUser;

      if (user == null) return;

      final data = await Supabase.instance.client
          .from('profiles')
          .select()
          .eq('id', user.id)
          .single();

      namaController.text = data['name'] ?? '';

      hpController.text = data['phone'] ?? '';

      alamatController.text = data['address'] ?? '';
    } catch (e) {
      debugPrint("Error load profile: $e");
    }
  }

  @override
  void dispose() {
    namaController.dispose();

    hpController.dispose();

    alamatController.dispose();

    catatanController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    /// 🚚 ONGKIR
    int ongkir = shipping == "Reguler"
        ? 10000
        : shipping == "Express"
        ? 20000
        : 35000;

    /// 💰 SUBTOTAL
    double subtotal = 0;

    for (var item in cart.cart) {
      subtotal += item.product.price * item.qty;
    }

    /// 💸 DISKON
    double potongan = 0;

    if (selectedVoucher == "Gratis Ongkir") {
      potongan = 10000;
    } else {
      potongan = subtotal * diskon;
    }

    /// 💵 TOTAL
    double total = subtotal + ongkir - potongan;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(title: const Text("Checkout")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// 📍 ALAMAT
            const Text(
              "Alamat Pengiriman",

              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            const SizedBox(height: 12),

            /// 👤 NAMA
            TextField(
              controller: namaController,

              decoration: InputDecoration(
                labelText: "Nama Penerima",

                prefixIcon: const Icon(Icons.person),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// 📱 HP
            TextField(
              controller: hpController,

              keyboardType: TextInputType.phone,

              decoration: InputDecoration(
                labelText: "Nomor HP",

                prefixIcon: const Icon(Icons.phone),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// 📍 ALAMAT
            TextField(
              controller: alamatController,

              maxLines: 3,

              decoration: InputDecoration(
                labelText: "Alamat Lengkap",

                prefixIcon: const Icon(Icons.location_on),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// 🚚 SHIPPING
            const Text(
              "Metode Pengiriman",

              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField(
              value: shipping,

              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              items: const [
                DropdownMenuItem(
                  value: "Reguler",

                  child: Text("Reguler - Rp10.000"),
                ),

                DropdownMenuItem(
                  value: "Express",

                  child: Text("Express - Rp20.000"),
                ),

                DropdownMenuItem(
                  value: "Instan",

                  child: Text("Instan - Rp35.000"),
                ),
              ],

              onChanged: (val) {
                setState(() {
                  shipping = val.toString();
                });
              },
            ),

            const SizedBox(height: 20),

            /// 🎟️ VOUCHER
            const Text(
              "Voucher",

              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 110,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,

                itemCount: vouchers.length,

                itemBuilder: (context, i) {
                  final v = vouchers[i];

                  bool selected = selectedVoucher == v["title"];

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedVoucher = v["title"].toString();

                        if (v["title"] == "Gratis Ongkir") {
                          diskon = 0;
                        } else {
                          diskon = v["value"] as double;
                        }
                      });
                    },

                    child: Container(
                      width: 180,

                      margin: const EdgeInsets.only(right: 12),

                      padding: const EdgeInsets.all(14),

                      decoration: BoxDecoration(
                        color: selected ? Colors.pink : Colors.white,

                        borderRadius: BorderRadius.circular(18),

                        border: Border.all(color: Colors.pink),

                        boxShadow: const [
                          BoxShadow(color: Colors.black12, blurRadius: 4),
                        ],
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Icon(
                            Icons.discount,

                            color: selected ? Colors.white : Colors.pink,
                          ),

                          const Spacer(),

                          Text(
                            v["title"].toString(),

                            style: TextStyle(
                              fontWeight: FontWeight.bold,

                              color: selected ? Colors.white : Colors.black,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            v["desc"].toString(),

                            style: TextStyle(
                              fontSize: 12,

                              color: selected ? Colors.white70 : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            /// 🛍️ PRODUK
            const Text(
              "Produk",

              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            const SizedBox(height: 10),

            ListView.builder(
              shrinkWrap: true,

              physics: const NeverScrollableScrollPhysics(),

              itemCount: cart.cart.length,

              itemBuilder: (context, i) {
                final item = cart.cart[i];

                final p = item.product;

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: ListTile(
                    leading: p.isAsset
                        ? Image.asset(p.image, width: 50)
                        : item.product.image.startsWith('http')
                        ? Image.network(
                            item.product.image,

                            width: 70,

                            height: 70,

                            fit: BoxFit.contain,

                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.image);
                            },
                          )
                        : Image.asset(
                            item.product.image,

                            width: 70,

                            height: 70,

                            fit: BoxFit.contain,

                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.image);
                            },
                          ),

                    title: Text(p.title),

                    subtitle: Text("Qty: ${item.qty}"),

                    trailing: Text("Rp ${(p.price * item.qty).toInt()}"),
                  ),
                );
              },
            ),

            const SizedBox(height: 120),
          ],
        ),
      ),

      /// 💰 TOTAL
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),

          decoration: const BoxDecoration(
            color: Colors.white,

            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              _row("Subtotal", "Rp ${subtotal.toInt()}"),

              _row("Ongkir", "Rp $ongkir"),

              _row("Diskon", "- Rp ${potongan.toInt()}"),

              const Divider(),

              _row("Total", "Rp ${total.toInt()}", bold: true),

              const SizedBox(height: 12),

              /// 🔥 BUTTON BAYAR
              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,

                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),

                  onPressed: isLoading
                      ? null
                      : () async {
                          /// 🔥 VALIDASI FORM
                          if (namaController.text.isEmpty ||
                              hpController.text.isEmpty ||
                              alamatController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Lengkapi alamat terlebih dahulu 😄",
                                ),
                              ),
                            );

                            return;
                          }

                          /// 🔥 VALIDASI CART
                          if (cart.cart.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Keranjang masih kosong 😄"),
                              ),
                            );

                            return;
                          }

                          setState(() {
                            isLoading = true;
                          });

                          try {
                            /// 🔥 SAVE ORDER
                            await Supabase.instance.client
                                .from('orders')
                                .insert({
                                  'customer_name': namaController.text,

                                  'phone': hpController.text,

                                  'address': alamatController.text,

                                  'shipping': shipping,

                                  'total': total,

                                  'status': 'Diproses',
                                });

                            /// 🔥 NOTIF
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                backgroundColor: Colors.green,

                                content: Text("Lanjut ke pembayaran 😄"),
                              ),
                            );

                            /// 🔥 GO PAYMENT
                            if (mounted) {
                              Navigator.pushNamed(context, '/payment');
                            }
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Error: $e")),
                            );
                          }

                          if (mounted) {
                            setState(() {
                              isLoading = false;
                            });
                          }
                        },

                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Bayar Sekarang"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔥 TOTAL ROW
  Widget _row(String left, String right, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(
            left,

            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),

          Text(
            right,

            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
