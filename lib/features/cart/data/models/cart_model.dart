import 'package:api_auth_test/features/products/data/models/product_model.dart';

class CartModel {
  final List<ProductModel> products;

  double get totalPrice => products.fold(0.0, (sum, product) {
   final double  productPrice = product.quantity * product.price;
   return sum + productPrice;
  });
  CartModel({required this.products});

  CartModel copyWith({List<ProductModel>? products}) {
    return CartModel(products: products ?? this.products);
  }
}
