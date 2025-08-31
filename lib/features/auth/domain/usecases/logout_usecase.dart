import 'package:todo_app_bloc/core/extensions/log_extension.dart';
import 'package:todo_app_bloc/core/utils/enums/auth_state_enum.dart';
import 'package:todo_app_bloc/features/auth/data/datasrc/local_data_src_impl.dart';
import 'package:todo_app_bloc/features/auth/data/model/auth_results_model.dart';
import 'package:todo_app_bloc/features/auth/data/repo/auth_repo_impl.dart';
import 'package:todo_app_bloc/features/auth/data/repo/user_repo_impl.dart';

class LogoutUsecase {
  final AuthRepoImpl authRepoImpl;
  final UserRepoImpl userRepoImpl;
  final LocalDataSrcImpl localDataSrcImpl;

  LogoutUsecase({
    required this.authRepoImpl,
    required this.userRepoImpl,
    required this.localDataSrcImpl,
  });

  Future<AuthResults> logout() async {
    try {
      // final authResults = await authRepoImpl.logoutUser();
      // final clearCachelogoutResult = await localDataSrcImpl.clearUserCache();

      return AuthResults(authStatus: AuthStatus.success);
    } catch (e) {
      e.log();
      return AuthResults(authStatus: AuthStatus.failuer, message: e.toString());
    }
  }
}
