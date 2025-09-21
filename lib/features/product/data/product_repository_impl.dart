import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/utils/constants.dart';
import '../domain/product_repository.dart';
import '../data/models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final http.Client client;
  final SharedPreferences prefs;
  ProductRepositoryImpl(this.client, this.prefs);

  static const cachedKey = 'CACHED_PRODUCTS';

  @override
  Future<List<Product>> fetchProducts({int limit = 20, int skip = 0, String? search, String? category}) async {
    final cache = prefs.getString(cachedKey);
    try {
      var url = '${AppConstants.baseUrl}/products?limit=$limit&skip=$skip';
      if (search != null && search.isNotEmpty) {
        url = '${AppConstants.baseUrl}/products/search?q=${Uri.encodeComponent(search)}&limit=$limit&skip=$skip';
      } else if (category != null && category.isNotEmpty) {
        url = '${AppConstants.baseUrl}/products/category/${Uri.encodeComponent(category)}?limit=$limit&skip=$skip';
      }
      final res = await client.get(Uri.parse(url));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final List list = data['products'] as List;
        final products = list.map((e) => Product.fromJson(e)).toList();
        await prefs.setString(cachedKey, jsonEncode(list));
        return products;
      } else {
        throw Exception('Products fetch failed');
      }
    } catch (_) {
      if (cache != null) {
        final cachedList = jsonDecode(cache) as List;
        return cachedList.map((e) => Product.fromJson(e)).toList();
      }
      rethrow;
    }
  }

  @override
  Future<Product> fetchProductDetail(int id) async {
    final key = 'PRODUCT_$id';
    final cache = prefs.getString(key);
    try {
      final res = await client.get(Uri.parse('${AppConstants.baseUrl}/products/$id'));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        await prefs.setString(key, jsonEncode(data));
        return Product.fromJson(data);
      } else {
        throw Exception('Product detail failed');
      }
    } catch (_) {
      if (cache != null) return Product.fromJson(jsonDecode(cache));
      rethrow;
    }
  }
}
