import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.white,

        elevation: 0,

        title: const Text("Profile"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            /// 🔥 PROFILE CARD
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xffFF5F9E), Color(0xffFF006E)],
                ),

                borderRadius: BorderRadius.circular(24),

                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 8),
                ],
              ),

              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 42,

                    backgroundColor: Colors.white,

                    child: Icon(Icons.person, size: 50, color: Colors.pink),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    user?.email ?? "User",

                    style: const TextStyle(
                      color: Colors.white,

                      fontWeight: FontWeight.bold,

                      fontSize: 22,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Glowify Member ✨",

                    style: TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 18),

                  /// ✏️ EDIT PROFILE
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,

                      foregroundColor: Colors.pink,
                    ),

                    onPressed: () {
                      showDialog(
                        context: context,

                        builder: (_) {
                          final nameController = TextEditingController();

                          return AlertDialog(
                            title: const Text("Edit Profile"),

                            content: TextField(
                              controller: nameController,

                              decoration: const InputDecoration(
                                hintText: "Masukkan nama baru",
                              ),
                            ),

                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },

                                child: const Text("Batal"),
                              ),

                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Profile berhasil diupdate 😄",
                                      ),
                                    ),
                                  );
                                },

                                child: const Text("Simpan"),
                              ),
                            ],
                          );
                        },
                      );
                    },

                    icon: const Icon(Icons.edit),

                    label: const Text("Edit Profile"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// 📦 RIWAYAT
            _menu(
              context,

              icon: Icons.shopping_bag,

              title: "Riwayat Pesanan",

              onTap: () {
                Navigator.pushNamed(context, '/history');
              },
            ),

            /// ❤️ WISHLIST
            _menu(
              context,

              icon: Icons.favorite,

              title: "Wishlist",

              onTap: () {
                Navigator.pushNamed(context, '/wishlist');
              },
            ),

            /// ❓ BANTUAN
            _menu(
              context,

              icon: Icons.help,

              title: "Bantuan",

              onTap: () {
                showDialog(
                  context: context,

                  builder: (_) => AlertDialog(
                    title: const Text("Bantuan"),

                    content: const Column(
                      mainAxisSize: MainAxisSize.min,

                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text("Jika ada kendala silakan hubungi admin 😄"),

                        SizedBox(height: 12),

                        Text("WhatsApp: 08123456789"),

                        Text("Email: support@glowify.com"),
                      ],
                    ),

                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        child: const Text("Tutup"),
                      ),
                    ],
                  ),
                );
              },
            ),

            /// 🚪 LOGOUT
            _menu(
              context,

              icon: Icons.logout,

              title: "Logout",

              color: Colors.red,

              onTap: () async {
                await Supabase.instance.client.auth.signOut();

                if (context.mounted) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/login',
                    (route) => false,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  /// 🔥 MENU TILE
  Widget _menu(
    BuildContext context, {
    required IconData icon,

    required String title,

    required VoidCallback onTap,

    Color color = Colors.pink,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),

      child: ListTile(
        onTap: onTap,

        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),

          child: Icon(icon, color: color),
        ),

        title: Text(title),

        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
