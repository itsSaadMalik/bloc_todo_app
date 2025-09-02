sealed class AuthState {}

class AuthStateInitial extends AuthState {}

class AuthStateLoading extends AuthState {}

class AuthStateLoggedOut extends AuthState {}

class AuthStateSuccess extends AuthState {
  final String uid;
  final String email;
  final String? message;

  AuthStateSuccess({required this.uid, required this.email, this.message});
}

class AuthStateFailure extends AuthState {
  final String errorMessage;

  AuthStateFailure({required this.errorMessage});
}
