import 'package:api_auth_test/core/service_locator/service_locator.dart';
import 'package:api_auth_test/features/products/presentation/cubit/products_cubit.dart';
import 'package:api_auth_test/features/products/presentation/views/widgets/products_section.dart';
import 'package:api_auth_test/features/products/presentation/views/widgets/shopping_cart_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: productScreenAppbar(),
      body: BlocProvider(
        create: (context) => getIt<ProductsCubit>()..getAllProducts(),
        child: ProductsSection(),
      ),
    );
  }

  AppBar productScreenAppbar() {
    return AppBar(
      backgroundColor: Colors.teal,
      title: const Text(
        'Products',
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
      ),
      actions: [ShoppingCartButton()],
    );
  }
}
