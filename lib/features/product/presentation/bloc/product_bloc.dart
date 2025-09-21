import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/product_model.dart';
import '../../domain/product_repository.dart';
part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;
  int skip = 0;
  final int limit = 20;
  bool hasMore = true;
  String? currentSearch;
  String? currentCategory;

  ProductBloc(this.repository) : super(ProductInitial()) {
    on<FetchProducts>((event, emit) async {
      if (event.refresh == true) {
        skip = 0;
        hasMore = true;
      }
      if (!hasMore && event.refresh != true) return;

      final existing = state is ProductLoaded ? (state as ProductLoaded).products : <Product>[];
      emit(ProductLoading(products: existing));
      try {
        currentSearch = event.search ?? currentSearch;
        currentCategory = event.category ?? currentCategory;
        final products = await repository.fetchProducts(limit: limit, skip: skip, search: currentSearch, category: currentCategory);
        if (products.isEmpty) {
          hasMore = false;
          if (existing.isEmpty) {
            emit(ProductEmpty());
          } else {
            emit(ProductLoaded(products: existing));
          }
          return;
        }
        skip += products.length;
        final all = [...existing, ...products];
        emit(ProductLoaded(products: all));
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });
  }
}
