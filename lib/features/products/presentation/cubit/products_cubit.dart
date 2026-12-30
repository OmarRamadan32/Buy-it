import 'package:api_auth_test/features/products/data/models/product_model.dart';
import 'package:api_auth_test/features/products/data/repos/products_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit({required this._repo}) : super(ProductsInitial());
 final ProductsRepo _repo;

  Future<void> getAllProducts() async {
    emit(ProductsLoading());
    final response = await _repo.getAllProducts();
    response.fold((error) => emit(ProductsFailure(message: error.message)),
    
     (products) => emit(ProductsSuccess(productsList: products)),);
  }
}
