import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PdfReportScreen extends StatefulWidget {
  const PdfReportScreen({super.key});

  @override
  State<PdfReportScreen> createState() => _PdfReportScreenState();
}

class _PdfReportScreenState extends State<PdfReportScreen> {
  List orders = [];

  double totalRevenue = 0;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadOrders();
  }

  /// 🔥 LOAD DATA
  Future<void> loadOrders() async {
    final data = await Supabase.instance.client
        .from('orders')
        .select()
        .order('created_at', ascending: false);

    double revenue = 0;

    for (var order in data) {
      revenue += (order['total'] ?? 0).toDouble();
    }

    setState(() {
      orders = data;

      totalRevenue = revenue;

      isLoading = false;
    });
  }

  /// 📄 EXPORT PDF
  Future<void> exportPdf() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        build: (context) => [
          pw.Text(
            "Laporan Penjualan",

            style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
          ),

          pw.SizedBox(height: 20),

          pw.Text("Total Revenue: Rp ${totalRevenue.toInt()}"),

          pw.SizedBox(height: 20),

          pw.TableHelper.fromTextArray(
            headers: ["Customer", "Total", "Status"],

            data: orders.map((order) {
              return [
                order['name'].toString(),

                "Rp ${order['total'].toInt()}",

                order['status'].toString(),
              ];
            }).toList(),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,

        title: const Text("PDF Report 📄"),
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  /// 💰 REVENUE
                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(20),

                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 6),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          "Total Revenue",

                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Rp ${totalRevenue.toInt()}",

                          style: const TextStyle(
                            fontSize: 34,

                            fontWeight: FontWeight.bold,

                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    "Daftar Pesanan",

                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 14),

                  /// 📦 ORDER LIST
                  Expanded(
                    child: ListView.builder(
                      itemCount: orders.length,

                      itemBuilder: (context, i) {
                        final order = orders[i];

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),

                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.pink.shade100,

                              child: const Icon(Icons.shopping_bag),
                            ),

                            title: Text(order['name']),

                            subtitle: Text(order['status']),

                            trailing: Text("Rp ${order['total'].toInt()}"),
                          ),
                        );
                      },
                    ),
                  ),

                  /// 📄 BUTTON
                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,

                        padding: const EdgeInsets.symmetric(vertical: 16),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),

                      onPressed: exportPdf,

                      icon: const Icon(Icons.picture_as_pdf),

                      label: const Text("Export PDF"),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
