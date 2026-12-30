import 'package:api_auth_test/features/products/data/models/product_model.dart';
import 'package:api_auth_test/features/products/presentation/views/widgets/product_details_action_section.dart';
import 'package:api_auth_test/features/products/presentation/views/widgets/product_details_image_section.dart';
import 'package:api_auth_test/features/products/presentation/views/widgets/product_details_info_section.dart';
import 'package:api_auth_test/features/products/presentation/views/widgets/shopping_cart_button.dart';
import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [ShoppingCartButton()],
        backgroundColor: Colors.teal,
        title: const Text(
          'Product Details',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductDetailsImageSection(thumbnail: product.thumbnail),
            const SizedBox(height: 20),
            ProductDetailsInfoSection(product: product),
            const Spacer(),
            ProductDetailsActionSection(product: product),
          ],
        ),
      ),
    );
  }
}
