import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'admin_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  /// 🔥 CONTROLLER
  final email = TextEditingController();

  final pass = TextEditingController();

  /// 🔥 STATE
  bool isLoading = false;

  bool showPassword = false;

  /// 🔥 ANIMATION
  late AnimationController _controller;

  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,

      duration: const Duration(milliseconds: 800),
    );

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();
  }

  /// 🔥 LOGIN
  Future<void> login() async {
    /// VALIDASI
    if (email.text.isEmpty || pass.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Isi semua field 😄")));

      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      /// 🔥 LOGIN SUPABASE
      final res = await Supabase.instance.client.auth.signInWithPassword(
        email: email.text.trim(),

        password: pass.text.trim(),
      );

      /// 🔥 SUCCESS LOGIN
      if (res.user != null) {
        /// 🛠️ ADMIN
        if (email.text.trim() == "admin@gmail.com") {
          Navigator.pushReplacement(
            context,

            MaterialPageRoute(builder: (_) => const AdminScreen()),
          );
        }
        /// 👤 USER
        else {
          Navigator.pushReplacementNamed(context, '/home');
        }
      }
    }
    /// ❌ AUTH ERROR
    on AuthException catch (e) {
      String message = "Terjadi kesalahan";

      if (e.message.contains('Invalid login credentials')) {
        message = "Email atau password salah 😄";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text(message)),
      );
    }
    /// ❌ OTHER ERROR
    catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text(e.toString())),
      );
    }

    /// 🔥 STOP LOADING
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();

    email.dispose();

    pass.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: _fade,

        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFF9A9E), Color(0xFFFAD0C4), Color(0xFFFBC2EB)],

              begin: Alignment.topLeft,

              end: Alignment.bottomRight,
            ),
          ),

          child: Center(
            child: SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.all(20),

                padding: const EdgeInsets.all(24),

                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),

                  borderRadius: BorderRadius.circular(24),

                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,

                      blurRadius: 20,

                      offset: Offset(0, 10),
                    ),
                  ],
                ),

                child: Column(
                  mainAxisSize: MainAxisSize.min,

                  children: [
                    /// 🌸 LOGO
                    Image.asset('assets/images/logo.png', width: 100),

                    const SizedBox(height: 16),

                    const Text(
                      "Glowify Beauty Store",

                      style: TextStyle(
                        fontSize: 24,

                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      "Make You More Beautiful 💖",

                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 28),

                    /// 📧 EMAIL
                    TextField(
                      controller: email,

                      keyboardType: TextInputType.emailAddress,

                      decoration: InputDecoration(
                        labelText: "Email",

                        prefixIcon: const Icon(Icons.email),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// 🔒 PASSWORD
                    TextField(
                      controller: pass,

                      obscureText: !showPassword,

                      decoration: InputDecoration(
                        labelText: "Password",

                        prefixIcon: const Icon(Icons.lock),

                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              showPassword = !showPassword;
                            });
                          },

                          icon: Icon(
                            showPassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 26),

                    /// 🔥 LOGIN BUTTON
                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink,

                          padding: const EdgeInsets.symmetric(vertical: 14),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),

                        onPressed: isLoading ? null : login,

                        child: isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text("Login"),
                      ),
                    ),

                    const SizedBox(height: 14),

                    /// 🔁 REGISTER
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/register');
                      },

                      child: const Text("Belum punya akun? Daftar"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
