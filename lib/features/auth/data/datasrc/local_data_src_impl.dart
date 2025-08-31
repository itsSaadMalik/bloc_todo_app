import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app_bloc/core/extensions/log_extension.dart';
import 'package:todo_app_bloc/core/utils/enums/auth_state_enum.dart';
import 'package:todo_app_bloc/features/auth/data/model/auth_results_model.dart';
import 'package:todo_app_bloc/features/auth/data/model/user_model.dart';

class LocalDataSrcImpl {
  final SharedPreferences sharedPreferences;

  LocalDataSrcImpl({required this.sharedPreferences});

  Future<AuthResults> saveLogin() async {
    try {
      await sharedPreferences.setBool('is_logged_in', true);
      return AuthResults(
        authStatus: AuthStatus.success,
        message: 'login saved!',
      );
    } catch (e) {
      return AuthResults(authStatus: AuthStatus.failuer, message: '$e');
    }
  }

  Future<bool> getLogin() async {
    try {
      return sharedPreferences.getBool('is_logged_in') ?? false;
    } catch (e) {
      e.log();
      return false;
    }
  }

  @override
  Future<bool> saveUser({required UserModel user}) async {
    try {
      return await sharedPreferences.setString('user_details', user.toJson());
    } catch (e) {
      e.log();
      return false;
    }
  }

  @override
  Future<UserModel?> getCachedUserDetails() async {
    try {
      return UserModel.fromJson(
        (sharedPreferences.getString('user_details')) ?? '',
      );
    } catch (e) {
      e.log();
      return null;
    }
  }

  Future<AuthResults> clearUserCache() async {
    try {
      await sharedPreferences.clear();
      return AuthResults(
        authStatus: AuthStatus.success,
        message: 'user data cleared',
      );
    } catch (e) {
      e.log();
      return AuthResults(authStatus: AuthStatus.failuer, message: e.toString());
    }
  }
}
