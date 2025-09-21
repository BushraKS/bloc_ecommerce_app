part of 'cart_bloc.dart';

abstract class CartEvent {}

class LoadCart extends CartEvent {}

class AddToCart extends CartEvent {
  final Product product;
  AddToCart(this.product);
}

class RemoveFromCart extends CartEvent {
  final Product product;
  RemoveFromCart(this.product);
}

class UpdateQuantity extends CartEvent {
  final Product product;
  final int quantity;
  UpdateQuantity({required this.product, required this.quantity});
}
