part of 'cart_cubit.dart';

@immutable
sealed class CartState {}

final class CartProductsState extends CartState {
 final CartModel cart ;
  CartProductsState({required this.cart});
}
