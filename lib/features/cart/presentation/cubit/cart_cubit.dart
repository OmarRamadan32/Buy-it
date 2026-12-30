import 'package:api_auth_test/features/cart/data/models/cart_model.dart';
import 'package:api_auth_test/features/products/data/models/product_model.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
part 'cart_state.dart';

class CartCubit extends Cubit<CartProductsState> {
  CartCubit() : super(CartProductsState(cart: CartModel(products: [])));

  void addProductToCart(ProductModel product) {
    final updatedProducts = [...state.cart.products];
    final existingProductIndex = updatedProducts.indexWhere(
      (cartProduct) => cartProduct.id == product.id,
    );
    if (existingProductIndex != -1) {
      increaseProductQuantity(product);
    } else {
      updatedProducts.add(product);
      emit(
        CartProductsState(cart: state.cart.copyWith(products: updatedProducts)),
      );
    }
  }

  void removeProductFromCart(ProductModel product) {
    final List<ProductModel> updatedProducts = [...state.cart.products];
    updatedProducts.removeWhere((element) => element.id == product.id);
    emit(
      CartProductsState(cart: state.cart.copyWith(products: updatedProducts)),
    );
  }

  void increaseProductQuantity(ProductModel product) {
    final updatedProducts = [...state.cart.products];
    final productIndex = updatedProducts.indexWhere(
      (cartProduct) => cartProduct.id == product.id,
    );

    if (productIndex == -1) return;

    final cartProduct = updatedProducts[productIndex];
    updatedProducts[productIndex] = cartProduct.copyWith(
      quantity: cartProduct.quantity + 1,
    );

    emit(
      CartProductsState(cart: state.cart.copyWith(products: updatedProducts)),
    );
  }

  void decreaseProductQuantity(ProductModel product) {
    final updatedProducts = [...state.cart.products];
    final productIndex = updatedProducts.indexWhere(
      (cartProduct) => cartProduct.id == product.id,
    );
    if (product.quantity == 1) return;
    if (productIndex == -1) return;

    final cartProduct = updatedProducts[productIndex];
    if (cartProduct.quantity <= 1) {
      updatedProducts.removeAt(productIndex);
    } else {
      updatedProducts[productIndex] = cartProduct.copyWith(
        quantity: cartProduct.quantity - 1,
      );
    }

    emit(
      CartProductsState(cart: state.cart.copyWith(products: updatedProducts)),
    );
  }

  void clearCart() {
    emit(CartProductsState(cart: CartModel(products: [])));
  }
}
