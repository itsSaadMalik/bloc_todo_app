import 'package:todo_app_bloc/features/auth/data/datasrc/auth_datasrc_impl.dart';
import 'package:todo_app_bloc/features/auth/data/model/auth_results_model.dart';
import 'package:todo_app_bloc/features/auth/domain/repos/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthDatasrcImpl authDatasrcImpl;

  AuthRepoImpl({required this.authDatasrcImpl});
  @override
  Future<AuthResults> loginUser({
    required String email,
    required String pass,
  }) async => await authDatasrcImpl.login(email: email, pass: pass);

  @override
  Future<AuthResults> logoutUser() async => authDatasrcImpl.logout();

  @override
  Future<AuthResults> signUpUser({
    required String email,
    required String pass,
  }) {
    // TODO: implement signUpUser
    throw UnimplementedError();
  }
}
