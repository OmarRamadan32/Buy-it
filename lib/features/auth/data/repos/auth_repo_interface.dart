import 'package:api_auth_test/core/errors/failure.dart';
import 'package:api_auth_test/features/auth/data/models/login_model.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepoInterface {
  Future<Either<Failure, void>> login(LoginModel userModel);
}
