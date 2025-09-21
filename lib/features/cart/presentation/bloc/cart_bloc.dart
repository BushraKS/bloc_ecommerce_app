import 'package:ecommerce_app_with_bloc/features/product/data/models/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/cart_repository.dart';
part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository repository;
  CartBloc(this.repository) : super(CartInitial()) {
    on<LoadCart>((event, emit) {
      emit(CartLoading());
      final items = repository.getCartItems();
      emit(CartLoaded(items: items));
    });

    on<AddToCart>((event, emit) async {
      final items = repository.getCartItems();
      final idx = items.indexWhere((i) => i.product.id == event.product.id);
      if (idx >= 0) {
        items[idx].quantity += 1;
      } else {
        items.add(CartItem(product: event.product, quantity: 1));
      }
      await repository.saveCartItems(items);
      emit(CartLoaded(items: items));
    });

    on<RemoveFromCart>((event, emit) async {
      final items = repository.getCartItems();
      items.removeWhere((i) => i.product.id == event.product.id);
      await repository.saveCartItems(items);
      emit(CartLoaded(items: items));
    });

    on<UpdateQuantity>((event, emit) async {
      final items = repository.getCartItems();
      final idx = items.indexWhere((i) => i.product.id == event.product.id);
      if (idx >= 0) {
        if (event.quantity <= 0) {
          items.removeAt(idx);
        } else {
          items[idx].quantity = event.quantity;
        }
        await repository.saveCartItems(items);
      }
      emit(CartLoaded(items: items));
    });
  }
}
