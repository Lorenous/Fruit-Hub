import 'package:firebase_auth/firebase_auth.dart';
import 'package:fruits_hub/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({required super.id, required super.name, required super.email});

  factory UserModel.fromFirebaseUser(User user) {
    return UserModel(
      id: user.uid,
      name: user.displayName ?? '',
      email: user.email ?? '',
    );
  }
  factory UserModel.fromJson(Map<String, dynamic> data) {
    return UserModel(id: data['id'], name: data['name'], email: data['email']);
  }
  factory UserModel.fromUserEntity(UserEntity user) {
    return UserModel(id: user.id, name: user.name, email: user.email);
  }
  Map<String, dynamic> toMap() {
    return {'name': name, 'id': id, "email": email};
  }
}
