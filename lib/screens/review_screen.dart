import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  int rating = 5;

  final TextEditingController review = TextEditingController();

  bool isLoading = false;

  /// 🔥 SAVE REVIEW
  Future<void> saveReview() async {
    try {
      setState(() {
        isLoading = true;
      });

      final user = Supabase.instance.client.auth.currentUser;

      await Supabase.instance.client.from('reviews').insert({
        'username': user?.email ?? 'User',

        'comment': review.text,

        'rating': rating,
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Review berhasil dikirim 🎉")),
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(title: const Text("Beri Penilaian")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// 🔥 PRODUCT CARD
            Container(
              padding: const EdgeInsets.all(16),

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

              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),

                    child: Image.asset(
                      "assets/images/logo.png",

                      width: 90,
                      height: 90,

                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: const [
                        Text(
                          "Glowify Beauty Product",

                          style: TextStyle(
                            fontWeight: FontWeight.bold,

                            fontSize: 17,
                          ),
                        ),

                        SizedBox(height: 8),

                        Text("Terima kasih sudah berbelanja 💖"),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            /// ⭐ TITLE
            const Text(
              "Bagaimana produk ini?",

              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            /// ⭐ STAR
            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                    setState(() {
                      rating = index + 1;
                    });
                  },

                  icon: Icon(
                    index < rating ? Icons.star : Icons.star_border,

                    color: Colors.amber,

                    size: 40,
                  ),
                );
              }),
            ),

            const SizedBox(height: 28),

            /// 📝 REVIEW
            const Text(
              "Tulis Review",

              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: review,

              maxLines: 5,

              decoration: InputDecoration(
                hintText: "Tulis pengalaman kamu 😄",

                filled: true,

                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),

                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// 📸 FOTO
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(24),
              ),

              child: Column(
                children: [
                  const Icon(Icons.photo_camera, size: 50, color: Colors.pink),

                  const SizedBox(height: 12),

                  const Text(
                    "Tambah Foto Review",

                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Upload foto coming soon 😄"),
                        ),
                      );
                    },

                    child: const Text("Upload Foto"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            /// 🚀 BUTTON
            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,

                  padding: const EdgeInsets.symmetric(vertical: 16),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                onPressed: isLoading
                    ? null
                    : () {
                        if (review.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Review belum diisi 😄"),
                            ),
                          );

                          return;
                        }

                        saveReview();
                      },

                icon: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,

                        child: CircularProgressIndicator(
                          color: Colors.white,

                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.send),

                label: Text(isLoading ? "Mengirim..." : "Kirim Review"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
