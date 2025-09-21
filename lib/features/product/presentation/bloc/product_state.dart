part of 'product_bloc.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}
class ProductLoading extends ProductState {
  final List<Product> products;
  ProductLoading({this.products = const []});
}
class ProductLoaded extends ProductState {
  final List<Product> products;
  ProductLoaded({required this.products});
}
class ProductEmpty extends ProductState {}
class ProductError extends ProductState {
  final String message;
  ProductError(this.message);
}
