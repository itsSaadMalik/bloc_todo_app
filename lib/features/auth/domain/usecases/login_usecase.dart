import 'package:todo_app_bloc/core/extensions/log_extension.dart';
import 'package:todo_app_bloc/core/utils/enums/auth_state_enum.dart';
import 'package:todo_app_bloc/features/auth/data/datasrc/local_data_src_impl.dart';
import 'package:todo_app_bloc/features/auth/data/model/auth_results_model.dart';
import 'package:todo_app_bloc/features/auth/data/repo/auth_repo_impl.dart';
import 'package:todo_app_bloc/features/auth/data/repo/user_repo_impl.dart';

class LoginUsecase {
  final AuthRepoImpl authRepoImpl;
  final UserRepoImpl userRepoImpl;
  final LocalDataSrcImpl localDataSrcImpl;

  LoginUsecase({
    required this.authRepoImpl,
    required this.userRepoImpl,
    required this.localDataSrcImpl,
  });

  Future<AuthResults> login({
    required String email,
    required String pass,
  }) async {
    try {
      final authResults = await authRepoImpl.loginUser(
        email: email,
        pass: pass,
      );
      // userRepoImpl.fetchUserData(uid: authResults.message)
      // userRepoImpl.cacheUserLocally(user: );
      await localDataSrcImpl.saveLogin();

      return authResults;
    } catch (e) {
      e.log();
      return AuthResults(authStatus: AuthStatus.failuer, message: e.toString());
    }
  }
}
