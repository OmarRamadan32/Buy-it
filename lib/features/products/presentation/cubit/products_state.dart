part of 'products_cubit.dart';

@immutable
sealed class ProductsState {}

final class ProductsInitial extends ProductsState {}

final class ProductsLoading extends ProductsState {}

final class ProductsFailure extends ProductsState {
    final String message;

  new({required this.message});
}

final class ProductsSuccess extends ProductsState {
  final List<ProductModel> productsList;

  new({required this.productsList});

}
