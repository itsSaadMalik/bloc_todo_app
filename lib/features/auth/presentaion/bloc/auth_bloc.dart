import 'package:bloc/bloc.dart';
import 'package:todo_app_bloc/core/extensions/log_extension.dart';
import 'package:todo_app_bloc/core/utils/enums/auth_state_enum.dart';
import 'package:todo_app_bloc/features/auth/data/datasrc/local_data_src_impl.dart';
import 'package:todo_app_bloc/features/auth/domain/usecases/login_usecase.dart';
import 'package:todo_app_bloc/features/auth/domain/usecases/logout_usecase.dart';
import 'package:todo_app_bloc/features/auth/presentaion/bloc/auth_event.dart';
import 'package:todo_app_bloc/features/auth/presentaion/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase loginUsecase;
  final LogoutUsecase logoutUsecase;
  final LocalDataSrcImpl localDataSrcImpl;
  AuthBloc({
    required this.loginUsecase,
    required this.logoutUsecase,
    required this.localDataSrcImpl,
  }) : super(AuthStateInitial()) {
    on<AuthLoginRequested>((event, emit) async {
      try {
        final email = event.email;
        final pass = event.pass;
        if (email.trim().isNotEmpty) {
          email.log();
          if (!(pass.length >= 6)) {
            'password should be greater than 6 chars'.log();

            return emit(
              AuthStateFailure(
                errorMessage: 'password should be greater than 6 chars',
              ),
            );
          }
          final authResults = await loginUsecase.login(
            email: email,
            pass: pass,
          );
          authResults.authStatus.log();
          if (authResults.authStatus == AuthStatus.success) {
            await Future.delayed(Duration(seconds: 2));
            'here reached'.log();
            return emit(
              AuthStateSuccess(
                uid: '${authResults.message} $email',
                email: email,
                message: 'Successfully LoggedIn',
              ),
            );
          } else {
            return emit(
              AuthStateFailure(
                errorMessage: 'some error in Auth: ${authResults.message}',
              ),
            );
          }
        } else {
          return emit(AuthStateFailure(errorMessage: 'please enter email'));
        }
      } catch (e) {
        return;
      }
    });

    on<AuthLogoutRequested>((event, emit) async {
      final logoutResult = await logoutUsecase.logout();
      if (logoutResult.authStatus == AuthStatus.success) {
        return emit(AuthStateLoggedOut());
      }
    });

    on<AuthLoginStatusRequested>((event, emit) async {
      final isloggedIn = await localDataSrcImpl.getLogin();
      isloggedIn.log(start: 'login status : ');
      if (isloggedIn) {
        //  localDataSrcImpl.getCachedUserDetails();
        return emit(AuthStateSuccess(uid: 'saad here', email: 'email'));
      } else {
        return emit(AuthStateLoggedOut());
      }
    });
  }
}
