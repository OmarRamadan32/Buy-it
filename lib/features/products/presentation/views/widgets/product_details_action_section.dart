import 'package:api_auth_test/core/helpers/show_snackbar.dart';
import 'package:api_auth_test/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:api_auth_test/features/products/data/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailsActionSection extends StatelessWidget {
  const new({super.key, required this.product});
  final ProductModel product;

  void _addToCart(BuildContext context) {
    context.read<CartCubit>().addProductToCart(product);
    AppSnackbar.showSnackBar(context, message: "item added to cart");
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          _addToCart(context);
        },
        icon: const Icon(Icons.shopping_cart_outlined),
        label: const Text('Add to cart'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}
