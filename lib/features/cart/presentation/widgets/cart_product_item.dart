import 'package:api_auth_test/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:api_auth_test/features/products/data/models/product_model.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class CartProductItem extends StatelessWidget {
  const new({super.key, required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final CartCubit cubit = context.read<CartCubit>();
    final String productTotal = (product.quantity * product.price)
        .toStringAsFixed(2);
    return ListTile(
      leading: SizedBox(
        child: Image.network(
          product.thumbnail,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const ColoredBox(
              color: Color(0xFFE0E0E0),
              child: Icon(Icons.broken_image_outlined),
            );
          },
        ),
      ),
      title: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '\$${product.price.toStringAsFixed(2)} per unit',
            style: TextStyle(),
          ),
          // if (product.quantity > 1)
          Text(
            "Total Price: \$$productTotal",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Quantity"),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      cubit.decreaseProductQuantity(product);
                    },
                    visualDensity: VisualDensity.compact,
                    iconSize: 22,
                    icon: Icon(Icons.remove_circle_outline),
                  ),
                  Text('${product.quantity}', style: TextStyle(fontSize: 14)),
                  IconButton(
                    onPressed: () {
                      cubit.increaseProductQuantity(product);
                    },
                    visualDensity: VisualDensity.compact,
                    iconSize: 22,
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
            ],
          ),
          IconButton(
            onPressed: () {
              cubit.removeProductFromCart(product);
            },
            tooltip: 'Delete',
            visualDensity: VisualDensity.compact,
            iconSize: 22,
            icon: const Icon(
              Icons.delete_outline,
              color: Color.fromARGB(255, 255, 126, 126),
            ),
          ),
        ],
      ),
    );
  }
}
