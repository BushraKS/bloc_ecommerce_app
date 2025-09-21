import 'package:ecommerce_app_with_bloc/features/product/data/models/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/wishlist_repository.dart';
part 'wishlist_event.dart';
part 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  final WishlistRepository repository;
  WishlistBloc(this.repository) : super(WishlistInitial()) {
    on<LoadWishlist>((event, emit) {
      emit(WishlistLoading());
      final items = repository.getWishlist();
      emit(WishlistLoaded(items: items));
    });

    on<AddToWishlist>((event, emit) async {
      final items = repository.getWishlist();
      if (!items.any((p) => p.id == event.product.id)) items.add(event.product);
      await repository.saveWishlist(items);
      emit(WishlistLoaded(items: items));
    });

    on<RemoveFromWishlist>((event, emit) async {
      final items = repository.getWishlist();
      items.removeWhere((p) => p.id == event.product.id);
      await repository.saveWishlist(items);
      emit(WishlistLoaded(items: items));
    });
  }
}
