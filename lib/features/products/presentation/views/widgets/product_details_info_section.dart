import 'package:api_auth_test/features/products/data/models/product_model.dart';
import 'package:flutter/material.dart';

class ProductDetailsInfoSection extends StatelessWidget {
  const new({super.key, required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.category,
          style: textTheme.labelLarge?.copyWith(
            color: Colors.teal,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          product.title,
          style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Text(
          '\$${product.price.toStringAsFixed(2)}',
          style: textTheme.titleLarge?.copyWith(
            color: Colors.teal,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Description',
          maxLines: 5,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          product.description,
          style: textTheme.bodyLarge?.copyWith(height: 1.5),
        ),
      ],
    );
  }
}
