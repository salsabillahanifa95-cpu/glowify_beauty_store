import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static final client = Supabase.instance.client;

  /// 🔥 GET PRODUCTS
  static Future<List<Map<String, dynamic>>> getProducts() async {
    try {
      final data = await client.from('products').select().order('id');

      return List<Map<String, dynamic>>.from(data);
    } catch (e) {
      debugPrint("GET PRODUCT ERROR: $e");

      return [];
    }
  }

  /// ➕ ADD PRODUCT
  static Future<void> addProduct({
    required String title,

    required double price,

    required String image,

    required String description,

    required String category,

    required int stock,
  }) async {
    try {
      /// 🔥 VALIDATION
      if (title.isEmpty ||
          image.isEmpty ||
          description.isEmpty ||
          category.isEmpty) {
        throw Exception("Semua field wajib diisi 😄");
      }

      if (price <= 0) {
        throw Exception("Harga harus lebih dari 0 😄");
      }

      if (stock < 0) {
        throw Exception("Stock tidak valid 😄");
      }

      await client.from('products').insert({
        'title': title,

        'price': price,

        'image': image,

        'description': description,

        'category': category,

        'stock': stock,
      });
    } catch (e) {
      debugPrint("ADD PRODUCT ERROR: $e");

      rethrow;
    }
  }

  /// ✏️ UPDATE PRODUCT
  static Future<void> updateProduct({
    required int id,

    required String title,

    required double price,

    required String image,

    required String description,

    required String category,

    required int stock,
  }) async {
    try {
      /// 🔥 VALIDATION
      if (title.isEmpty ||
          image.isEmpty ||
          description.isEmpty ||
          category.isEmpty) {
        throw Exception("Semua field wajib diisi 😄");
      }

      if (price <= 0) {
        throw Exception("Harga harus lebih dari 0 😄");
      }

      if (stock < 0) {
        throw Exception("Stock tidak valid 😄");
      }

      await client
          .from('products')
          .update({
            'title': title,

            'price': price,

            'image': image,

            'description': description,

            'category': category,

            'stock': stock,
          })
          .eq('id', id);
    } catch (e) {
      debugPrint("UPDATE PRODUCT ERROR: $e");

      rethrow;
    }
  }

  /// ❌ DELETE PRODUCT
  static Future<void> deleteProduct(int id) async {
    try {
      await client.from('products').delete().eq('id', id);
    } catch (e) {
      debugPrint("DELETE PRODUCT ERROR: $e");

      rethrow;
    }
  }

  /// 🛒 SAVE ORDER
  static Future<void> saveOrder({
    required String name,

    required String phone,

    required String address,

    required String shipping,

    required double total,
  }) async {
    try {
      /// 🔥 VALIDATION
      if (name.isEmpty ||
          phone.isEmpty ||
          address.isEmpty ||
          shipping.isEmpty) {
        throw Exception("Data checkout belum lengkap 😄");
      }

      await client.from('orders').insert({
        'customer_name': name,

        'phone': phone,

        'address': address,

        'shipping': shipping,

        'total': total,

        'status': 'Diproses',
      });
    } catch (e) {
      debugPrint("SAVE ORDER ERROR: $e");

      rethrow;
    }
  }
}
