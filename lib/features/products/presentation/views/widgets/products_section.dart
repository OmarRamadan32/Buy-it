import 'package:api_auth_test/features/products/presentation/cubit/products_cubit.dart';
import 'package:api_auth_test/features/products/presentation/views/widgets/product_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductsCubit, ProductsState>(
      builder: (context, state) {
        if (state is ProductsLoading) {
          return Center(child: CircularProgressIndicator());
        } else if (state is ProductsFailure) {
          return Center(child: Text(state.message));
        } else {
          final successState = state as ProductsSuccess;
          if (successState.productsList.isNotEmpty) {
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2 / 3,
              ),
              itemCount: successState.productsList.length,
              itemBuilder: (context, index) =>
                  ProductItemWidget(product: successState.productsList[index]),
            );
          } else {
            return Center(child: Text("No Products To Show"));
          }
        }
      },
      listener: (context, state) {},
    );
  }
}
