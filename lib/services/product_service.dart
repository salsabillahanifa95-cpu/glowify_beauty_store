import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/product.dart';

class ProductService {
  static final supabase = Supabase.instance.client;

  static Future<List<Product>> getProducts() async {
    final data = await supabase.from('products').select().order('id');

    return (data as List)
        .map(
          (e) => Product(
            id: e['id'] ?? 0,

            title: e['title'] ?? '',

            price: double.tryParse(e['price'].toString()) ?? 0,

            image: e['image'] ?? '',

            description: e['description'] ?? '',

            category: e['category'] ?? '',

            stock: e['stock'] ?? 0,

            /// 🔥 AUTO DETECT
            isAsset: !(e['image'] ?? '').toString().startsWith('http'),
          ),
        )
        .toList();
  }
}
