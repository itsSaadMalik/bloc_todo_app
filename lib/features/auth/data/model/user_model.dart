import 'dart:convert';

import 'package:todo_app_bloc/features/auth/domain/entity/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({required super.name, required super.email, super.uid});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'email': email, 'uid': uid};
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'] as String,
      email: map['email'] as String,
      uid: map['uid'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  bool operator ==(covariant UserModel other) => uid == other.uid;

  @override
  int get hashCode => uid.hashCode;
}
