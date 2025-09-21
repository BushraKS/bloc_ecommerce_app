import 'dart:convert';
import 'package:ecommerce_app_with_bloc/features/product/data/models/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WishlistRepository {
  final SharedPreferences prefs;
  static const key = 'WISHLIST';
  WishlistRepository(this.prefs);

  List<Product> getWishlist() {
    final s = prefs.getString(key);
    if (s == null) return [];
    final list = jsonDecode(s) as List;
    return list.map((e) => Product.fromJson(e)).toList();
  }

  Future<void> saveWishlist(List<Product> items) async {
    await prefs.setString(key, jsonEncode(items.map((e) => e.toJson()).toList()));
  }
}
