import '../data/models/product_model.dart';

abstract class ProductRepository {
  Future<List<Product>> fetchProducts({int limit = 20, int skip = 0, String? search, String? category});
  Future<Product> fetchProductDetail(int id);
}
