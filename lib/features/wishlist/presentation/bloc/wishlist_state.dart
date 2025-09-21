part of 'wishlist_bloc.dart';

abstract class WishlistState {}

class WishlistInitial extends WishlistState {}

class WishlistLoading extends WishlistState {}

class WishlistLoaded extends WishlistState {
  final List<Product> items;
  WishlistLoaded({required this.items});
}
