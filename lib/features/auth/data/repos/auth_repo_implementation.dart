import 'package:api_auth_test/core/constants/api_endpoints.dart';
import 'package:api_auth_test/core/constants/constants.dart';
import 'package:api_auth_test/core/errors/error_mapper.dart';
import 'package:api_auth_test/core/errors/failure.dart';
import 'package:api_auth_test/core/network/api_service.dart';
import 'package:api_auth_test/core/storage/token_storage.dart';
import 'package:api_auth_test/features/auth/data/models/login_model.dart';
import 'package:api_auth_test/features/auth/data/repos/auth_repo_interface.dart';
import 'package:dartz/dartz.dart';

class AuthRepoImplementation implements AuthRepoInterface {
  const AuthRepoImplementation({
    required this._api,
    required this._tokenStorage,
  });
  final ApiService _api;
  final TokenStorage _tokenStorage;

  /*
  the only Valid User:
  username: emilys
  password: emilyspass
  */

  @override
  Future<Either<Failure, void>> login(LoginModel userModel) async {
    try {
      final response = await _api.postMethod(
        endPoints: ApiEndpoints.loginEndPoint,
        data: userModel.toJson(),
      );
      _tokenStorage.saveAccessToken(response.data[AppKeys.accessKey]);
      _tokenStorage.saveRefreshToken(response.data[AppKeys.refreshKey]);
      return Right(null);
    } catch (e) {
      return Left(ErrorMapper.mapErrorToFailure(e));
    }
  }

}
