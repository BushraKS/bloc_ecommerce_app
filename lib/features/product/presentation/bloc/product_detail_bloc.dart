import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/product_repository.dart';
import '../../data/models/product_model.dart';

part 'product_detail_event.dart';
part 'product_detail_state.dart';

class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  final ProductRepository repository;
  ProductDetailBloc(this.repository) : super(ProductDetailInitial()) {
    on<LoadProductDetail>((event, emit) async {
      emit(ProductDetailLoading());
      try {
        final p = await repository.fetchProductDetail(event.id);
        emit(ProductDetailLoaded(p));
      } catch (e) {
        emit(ProductDetailError(e.toString()));
      }
    });
  }
}
