import 'package:flutter/material.dart';

import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();

  int currentIndex = 0;

  final List<Map<String, dynamic>> data = [
    {
      "image": "assets/images/logo.png",

      "title": "Makeup Premium 💄",

      "desc": "Temukan makeup terbaik untuk tampil lebih percaya diri",
    },

    {
      "image": "assets/images/logo.png",

      "title": "Gratis Ongkir 🚚",

      "desc": "Belanja lebih hemat dengan promo gratis ongkir",
    },

    {
      "image": "assets/images/logo.png",

      "title": "Produk Original ✨",

      "desc": "Semua produk Glowify dijamin original dan berkualitas",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            /// 🔥 SKIP
            Align(
              alignment: Alignment.topRight,

              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,

                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },

                child: const Text("Skip"),
              ),
            ),

            /// 🔥 PAGEVIEW
            Expanded(
              child: PageView.builder(
                controller: controller,

                itemCount: data.length,

                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },

                itemBuilder: (context, index) {
                  final item = data[index];

                  return Padding(
                    padding: const EdgeInsets.all(24),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        /// 🔥 IMAGE
                        Image.asset(item['image'], width: 220),

                        const SizedBox(height: 50),

                        /// 🔥 TITLE
                        Text(
                          item['title'],

                          textAlign: TextAlign.center,

                          style: const TextStyle(
                            fontSize: 30,

                            fontWeight: FontWeight.bold,

                            color: Colors.pink,
                          ),
                        ),

                        const SizedBox(height: 20),

                        /// 🔥 DESC
                        Text(
                          item['desc'],

                          textAlign: TextAlign.center,

                          style: const TextStyle(
                            fontSize: 17,

                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            /// 🔥 DOT
            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: List.generate(data.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),

                  margin: const EdgeInsets.symmetric(horizontal: 4),

                  width: currentIndex == index ? 24 : 10,

                  height: 10,

                  decoration: BoxDecoration(
                    color: currentIndex == index
                        ? Colors.pink
                        : Colors.grey.shade300,

                    borderRadius: BorderRadius.circular(20),
                  ),
                );
              }),
            ),

            const SizedBox(height: 40),

            /// 🔥 BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),

              child: SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,

                    padding: const EdgeInsets.symmetric(vertical: 16),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  onPressed: () {
                    if (currentIndex < data.length - 1) {
                      controller.nextPage(
                        duration: const Duration(milliseconds: 400),

                        curve: Curves.easeInOut,
                      );
                    } else {
                      Navigator.pushReplacement(
                        context,

                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      );
                    }
                  },

                  child: Text(
                    currentIndex == data.length - 1 ? "Get Started" : "Next",
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
