part of 'product_bloc.dart';

abstract class ProductEvent {}

class FetchProducts extends ProductEvent {
  final String? search;
  final String? category;
  final bool? refresh;
  FetchProducts({this.search, this.category, this.refresh = false});
}
