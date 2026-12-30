import 'package:api_auth_test/core/network/api_service.dart';
import 'package:api_auth_test/core/network/dio_service.dart';
import 'package:api_auth_test/core/storage/token_storage.dart';
import 'package:api_auth_test/features/auth/data/repos/auth_repo_implementation.dart';
import 'package:api_auth_test/features/auth/data/repos/auth_repo_interface.dart';
import 'package:api_auth_test/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:api_auth_test/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:api_auth_test/features/products/data/repos/products_repo.dart';
import 'package:api_auth_test/features/products/data/repos/products_repo_implementation.dart';
import 'package:api_auth_test/features/products/presentation/cubit/products_cubit.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  // - Storage and Networking
  getIt.registerSingleton<TokenStorage>(TokenStorage());
  getIt.registerSingleton<ApiService>(
    DioService(tokenStorage: getIt<TokenStorage>()),
  );

  // - Repositories
  getIt.registerLazySingleton<AuthRepoInterface>(
    () => AuthRepoImplementation(
      tokenStorage: getIt<TokenStorage>(),
      api: getIt<ApiService>(),
    ),
  );
  getIt.registerLazySingleton<ProductsRepo>(() => ProductsRepoImplementation(api: getIt<ApiService>()),);

  // - Cubits
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(repo: getIt<AuthRepoInterface>()),
  );
  getIt.registerFactory<ProductsCubit>(
    () => ProductsCubit(repo: getIt<ProductsRepo>())
  );
  getIt.registerLazySingleton(() => CartCubit(),);
}
