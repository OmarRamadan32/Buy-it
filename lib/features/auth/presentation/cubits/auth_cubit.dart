
import 'package:api_auth_test/features/auth/data/models/login_model.dart';
import 'package:api_auth_test/features/auth/data/repos/auth_repo_interface.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.repo,})
    : super(AuthInitial());
  AuthRepoInterface repo;

  Future<void> login({required LoginModel user}) async {
    emit(AuthLoading());
    final request = await repo.login(user);
    request.fold(
      (l) {
        emit(AuthFailure(message: l.message));
      },
      (r) {
        emit(AuthSuccess());
      },
    );
  }

}
