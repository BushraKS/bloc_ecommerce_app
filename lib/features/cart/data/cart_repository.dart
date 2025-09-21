import 'dart:convert';
import 'package:ecommerce_app_with_bloc/features/product/data/models/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartItem {
  final Product product;
  int quantity;
  CartItem({required this.product, this.quantity = 1});

  Map<String, dynamic> toJson() => {
        'product': product.toJson(),
        'quantity': quantity,
      };

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        product: Product.fromJson(json['product']),
        quantity: json['quantity'],
      );
}

class CartRepository {
  final SharedPreferences prefs;
  static const key = 'CART_ITEMS';
  CartRepository(this.prefs);

  List<CartItem> getCartItems() {
    final s = prefs.getString(key);
    if (s == null) return [];
    final list = jsonDecode(s) as List;
    return list.map((e) => CartItem.fromJson(e)).toList();
  }

  Future<void> saveCartItems(List<CartItem> items) async {
    await prefs.setString(key, jsonEncode(items.map((e) => e.toJson()).toList()));
  }

  Future<void> clearCart() async => await prefs.remove(key);
}
