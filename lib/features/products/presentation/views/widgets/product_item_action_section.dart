import 'package:api_auth_test/core/helpers/show_snackbar.dart';
import 'package:api_auth_test/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:api_auth_test/features/products/data/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductItemActionSection extends StatelessWidget {
  const new({super.key, required this.product});
  final ProductModel product;

  void _addToCart(BuildContext context) {
    context.read<CartCubit>().addProductToCart(product);
    AppSnackbar.showSnackBar(context, message: "item added to cart");
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '\$${product.price}',
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        Spacer(),
        IconButton(
          onPressed: () {
            _addToCart(context);
          },
          icon: Icon(Icons.add),
          style: ButtonStyle(
            iconColor: WidgetStatePropertyAll(Colors.teal),
            iconSize: WidgetStatePropertyAll(32),
          ),
        ),
      ],
    );
  }
}
