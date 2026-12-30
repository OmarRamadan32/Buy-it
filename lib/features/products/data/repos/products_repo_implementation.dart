import 'package:api_auth_test/core/constants/api_endpoints.dart';
import 'package:api_auth_test/core/errors/error_mapper.dart';
import 'package:api_auth_test/core/errors/failure.dart';
import 'package:api_auth_test/core/network/api_service.dart';
import 'package:api_auth_test/features/products/data/models/product_model.dart';
import 'package:api_auth_test/features/products/data/repos/products_repo.dart';
import 'package:dartz/dartz.dart';

class ProductsRepoImplementation implements ProductsRepo {
  final ApiService _api;
  ProductsRepoImplementation({required this._api});
  static String categoriedEndPoint =
      "${ApiEndpoints.productsEndPoint}/category/groceries";

  @override
  Future<Either<Failure, List<ProductModel>>> getAllProducts() async {
    try {
      final response = await _api.getMethod(
        categoriedEndPoint,
        queryParameters: {"limit": 12},
      );
      final List<ProductModel> productsList =
          (response.data["products"] as List)
              .map<ProductModel>((e) => ProductModel.fromJson(e))
              .toList();

      return Right(productsList);
    } catch (e) {
      return Left(ErrorMapper.mapErrorToFailure(e));
    }
  }
}
