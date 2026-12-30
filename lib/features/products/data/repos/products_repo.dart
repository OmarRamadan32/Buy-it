import 'package:api_auth_test/core/errors/failure.dart';
import 'package:api_auth_test/features/products/data/models/product_model.dart';
import 'package:dartz/dartz.dart';

abstract class ProductsRepo {
  Future<Either<Failure,List<ProductModel>>> getAllProducts();
}