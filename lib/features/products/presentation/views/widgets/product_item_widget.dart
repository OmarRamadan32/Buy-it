import 'package:api_auth_test/features/products/data/models/product_model.dart';
import 'package:api_auth_test/features/products/presentation/views/screens/product_details_screen.dart';
import 'package:api_auth_test/features/products/presentation/views/widgets/product_item_action_section.dart';
import 'package:api_auth_test/features/products/presentation/views/widgets/product_item_image_section.dart';
import 'package:api_auth_test/features/products/presentation/views/widgets/product_item_info_section.dart';
import 'package:flutter/material.dart';

class ProductItemWidget extends StatelessWidget {
  const ProductItemWidget({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsScreen(product: product),
          ),
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ProductItemimage(image: product.thumbnail),
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProductItemInfoSection(product: product),
                    const Spacer(),
                    ProductItemActionSection(product: product),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
