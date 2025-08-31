// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:firebase_auth/firebase_auth.dart';

import 'package:todo_app_bloc/core/utils/enums/auth_state_enum.dart';

class AuthResults {
  final AuthStatus authStatus;
  final String? message;
  final UserCredential? userCredential;

  AuthResults({required this.authStatus, this.message, this.userCredential});

  AuthResults copyWith({
    AuthStatus? authStatus,
    String? message,
    UserCredential? userCredential,
  }) {
    return AuthResults(
      authStatus: authStatus ?? this.authStatus,
      message: message ?? this.message,
      userCredential: userCredential ?? this.userCredential,
    );
  }
}
