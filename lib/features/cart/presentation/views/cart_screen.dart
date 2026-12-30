import 'package:api_auth_test/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:api_auth_test/features/cart/presentation/widgets/cart_buy_widget.dart';
import 'package:api_auth_test/features/cart/presentation/widgets/cart_product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text(
          'Cart',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: BlocBuilder<CartCubit, CartProductsState>(
        builder: (context, state) {
          final products = state.cart.products;
          return Column(
            children: [
              Expanded(
                child: products.isEmpty
                    ? const Center(child: Text('Your cart is empty'))
                    : ListView.builder(
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return Column(
                            children: [
                              CartProductItem(product: product),
                              Divider(),
                            ],
                          );
                        },
                      ),
              ),
              CartBuyWidget(),
            ],
          );
        },
      ),
    );
  }
}
