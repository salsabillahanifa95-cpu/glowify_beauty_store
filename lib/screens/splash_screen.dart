import 'package:flutter/material.dart';

import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> animation;

  @override
  void initState() {
    super.initState();

    /// 🔥 ANIMATION
    controller = AnimationController(
      vsync: this,

      duration: const Duration(seconds: 2),
    );

    animation = CurvedAnimation(parent: controller, curve: Curves.easeInOut);

    controller.forward();

    /// 🔥 DELAY
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  void dispose() {
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: FadeTransition(
          opacity: animation,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              /// 🔥 LOGO
              Image.asset('assets/images/logo.png', width: 180),

              const SizedBox(height: 24),

              /// 🔥 TITLE
              const Text(
                "Glowify Beauty",

                style: TextStyle(
                  fontSize: 30,

                  fontWeight: FontWeight.bold,

                  color: Colors.pink,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Beauty Store App 💄",

                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),

              const SizedBox(height: 40),

              /// 🔥 LOADING
              const CircularProgressIndicator(color: Colors.pink),
            ],
          ),
        ),
      ),
    );
  }
}
