import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../providers/cart_provider.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  /// 💳 PAYMENT METHOD
  String selected = "QRIS";

  /// 🔥 LOADING
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(title: const Text("Pembayaran")),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [
              /// 🔥 PAYMENT METHOD
              _method("QRIS"),

              _method("DANA"),

              _method("OVO"),

              _method("GoPay"),

              _method("BCA"),

              _method("SeaBank"),

              _method("COD"),

              const SizedBox(height: 20),

              /// 🔥 CONTENT
              Center(
                child: selected == "QRIS"
                    ? Container(
                        padding: const EdgeInsets.all(16),

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(20),

                          boxShadow: const [
                            BoxShadow(color: Colors.black12, blurRadius: 8),
                          ],
                        ),

                        child: Column(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            Image.network(
                              "https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=GlowifyStore",

                              width: 220,

                              height: 220,
                            ),

                            const SizedBox(height: 16),

                            const Text(
                              "Scan QRIS untuk bayar 😄",

                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      )
                    : selected == "DANA"
                    ? _ewallet("DANA", "081234567890", Colors.blue)
                    : selected == "OVO"
                    ? _ewallet("OVO", "081234567890", Colors.purple)
                    : selected == "GoPay"
                    ? _ewallet("GoPay", "081234567890", Colors.green)
                    : selected == "BCA"
                    ? _bank("BCA", "1234567890")
                    : selected == "SeaBank"
                    ? _bank("SeaBank", "9876543210")
                    : Container(
                        width: double.infinity,

                        padding: const EdgeInsets.all(20),

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: const Column(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            Icon(
                              Icons.local_shipping,

                              size: 70,

                              color: Colors.orange,
                            ),

                            SizedBox(height: 12),

                            Text(
                              "Bayar di tempat saat barang diterima 🚚",

                              textAlign: TextAlign.center,

                              style: TextStyle(
                                fontSize: 18,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),

              const SizedBox(height: 20),

              /// 💰 TOTAL
              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(18),

                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 6),
                  ],
                ),

                child: Column(
                  children: [
                    const Text(
                      "Total Pembayaran",

                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "Rp ${cart.totalPrice.toInt()}",

                      style: const TextStyle(
                        fontWeight: FontWeight.bold,

                        fontSize: 24,

                        color: Colors.pink,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              /// 🔥 BUTTON BAYAR
              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,

                    padding: const EdgeInsets.symmetric(vertical: 14),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),

                  onPressed: isLoading
                      ? null
                      : () async {
                          /// 🔥 VALIDASI CART
                          if (cart.cart.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Keranjang kosong 😄"),
                              ),
                            );

                            return;
                          }

                          setState(() {
                            isLoading = true;
                          });

                          try {
                            /// 🔥 SAVE ORDER
                            final user =
                                Supabase.instance.client.auth.currentUser;

                            await Supabase.instance.client
                                .from('orders')
                                .insert({
                                  'user_id': user!.id,

                                  'name': 'Customer',

                                  'phone': '08123456789',

                                  'address': 'Jakarta',

                                  'shipping': 'Reguler',

                                  'status': 'Diproses',

                                  'total': cart.totalPrice,
                                });

                            if (mounted) {
                              Navigator.pushReplacement(
                                context,

                                MaterialPageRoute(
                                  builder: (_) => Scaffold(
                                    backgroundColor: Colors.white,

                                    body: Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(24),

                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,

                                          children: [
                                            const Icon(
                                              Icons.check_circle,

                                              color: Colors.green,

                                              size: 120,
                                            ),

                                            const SizedBox(height: 20),

                                            const Text(
                                              "Pesanan Berhasil Dibuat 🎉",

                                              textAlign: TextAlign.center,

                                              style: TextStyle(
                                                fontSize: 26,

                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),

                                            const SizedBox(height: 12),

                                            const Text(
                                              "Pesanan kamu sedang diproses 😄",

                                              textAlign: TextAlign.center,

                                              style: TextStyle(
                                                color: Colors.grey,

                                                fontSize: 16,
                                              ),
                                            ),

                                            const SizedBox(height: 40),

                                            SizedBox(
                                              width: double.infinity,

                                              child: ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors.pink,

                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 14,
                                                      ),
                                                ),

                                                onPressed: () {
                                                  Navigator.pushReplacementNamed(
                                                    context,
                                                    '/history',
                                                  );
                                                },

                                                child: const Text(
                                                  "Lihat Riwayat Pesanan",
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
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
                      : Text(
                          selected == "COD"
                              ? "Pesan Sekarang"
                              : "Bayar Sekarang",

                          style: const TextStyle(
                            fontWeight: FontWeight.bold,

                            fontSize: 16,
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

  /// 💳 PAYMENT METHOD
  Widget _method(String name) {
    final active = selected == name;

    return GestureDetector(
      onTap: () {
        setState(() {
          selected = name;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),

        margin: const EdgeInsets.only(bottom: 10),

        padding: const EdgeInsets.all(14),

        decoration: BoxDecoration(
          color: active ? Colors.pink : Colors.white,

          border: Border.all(color: Colors.pink),

          borderRadius: BorderRadius.circular(14),

          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),

        child: Row(
          children: [
            Icon(
              name == "COD" ? Icons.local_shipping : Icons.payment,

              color: active ? Colors.white : Colors.pink,
            ),

            const SizedBox(width: 10),

            Text(
              name,

              style: TextStyle(
                color: active ? Colors.white : Colors.black,

                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🏦 BANK
  Widget _bank(String bank, String number) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          const Icon(Icons.account_balance, size: 70, color: Colors.blue),

          const SizedBox(height: 12),

          Text(
            "Transfer ke:\n\n$bank $number",

            textAlign: TextAlign.center,

            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  /// 💸 EWALLET
  Widget _ewallet(String title, String number, Color color) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(Icons.wallet, size: 70, color: color),

          const SizedBox(height: 12),

          Text(
            "$title\n\n$number",

            textAlign: TextAlign.center,

            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
