import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  /// 🔥 CONTROLLER
  final nameController = TextEditingController();

  final phoneController = TextEditingController();

  final addressController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  /// 👁️ SHOW PASSWORD
  bool isHidden = true;

  /// 🔥 LOADING
  bool isLoading = false;

  @override
  void dispose() {
    nameController.dispose();

    phoneController.dispose();

    addressController.dispose();

    emailController.dispose();

    passwordController.dispose();

    super.dispose();
  }

  /// 🔥 REGISTER
  Future<void> register() async {
    /// VALIDASI
    if (nameController.text.isEmpty ||
        phoneController.text.isEmpty ||
        addressController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Semua data wajib diisi 😄")),
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      /// 🔥 REGISTER AUTH
      final res = await Supabase.instance.client.auth.signUp(
        email: emailController.text.trim(),

        password: passwordController.text.trim(),
      );

      final user = res.user;

      /// 🔥 SAVE PROFILE
      if (user != null) {
        await Supabase.instance.client.from('profiles').upsert({
          'id': user.id,

          'name': nameController.text.trim(),

          'phone': phoneController.text.trim(),

          'address': addressController.text.trim(),

          'email': emailController.text.trim(),
        });
      }

      /// 🔥 SUCCESS
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.green,

            content: Text("Register berhasil 🎉"),
          ),
        );

        /// 🔥 PINDAH LOGIN
        Future.delayed(const Duration(seconds: 1), () {
          Navigator.pushReplacementNamed(context, '/login');
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text("Error: $e")),
      );
    }

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDE4EC),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Container(
              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(28),

                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 10),
                ],
              ),

              child: Column(
                children: [
                  /// 🔥 LOGO
                  Image.asset('assets/images/logo.png', height: 90),

                  const SizedBox(height: 10),

                  const Text(
                    "Daftar Akun",

                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    "Join Glowify Beauty Store 💖",

                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 24),

                  /// 👤 NAMA
                  TextField(
                    controller: nameController,

                    decoration: const InputDecoration(
                      labelText: "Nama",

                      prefixIcon: Icon(Icons.person),
                    ),
                  ),

                  const SizedBox(height: 14),

                  /// 📱 PHONE
                  TextField(
                    controller: phoneController,

                    keyboardType: TextInputType.phone,

                    decoration: const InputDecoration(
                      labelText: "No HP",

                      prefixIcon: Icon(Icons.phone),
                    ),
                  ),

                  const SizedBox(height: 14),

                  /// 📍 ADDRESS
                  TextField(
                    controller: addressController,

                    maxLines: 3,

                    decoration: const InputDecoration(
                      labelText: "Alamat",

                      prefixIcon: Icon(Icons.location_on),
                    ),
                  ),

                  const SizedBox(height: 14),

                  /// 📧 EMAIL
                  TextField(
                    controller: emailController,

                    keyboardType: TextInputType.emailAddress,

                    decoration: const InputDecoration(
                      labelText: "Email",

                      prefixIcon: Icon(Icons.email),
                    ),
                  ),

                  const SizedBox(height: 14),

                  /// 🔒 PASSWORD
                  TextField(
                    controller: passwordController,

                    obscureText: isHidden,

                    decoration: InputDecoration(
                      labelText: "Password",

                      prefixIcon: const Icon(Icons.lock),

                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isHidden = !isHidden;
                          });
                        },

                        icon: Icon(
                          isHidden ? Icons.visibility : Icons.visibility_off,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 26),

                  /// 🔥 BUTTON
                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(
                      onPressed: isLoading ? null : register,

                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("Daftar"),
                    ),
                  ),

                  const SizedBox(height: 18),

                  /// 🔐 LOGIN
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      const Text("Sudah punya akun?"),

                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, '/login');
                        },

                        child: const Text("Login"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
