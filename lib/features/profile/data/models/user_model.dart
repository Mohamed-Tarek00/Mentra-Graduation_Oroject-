import 'package:mentra/features/profile/domain/entities/user_entity.dart';

class UserModel {
  final String displayName;
  final String email;
  final String userName;
  final int age;
  final String? profilePicturePath;

  const UserModel({
    required this.displayName,
    required this.email,
    required this.userName,
    required this.age,
    required this.profilePicturePath,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      displayName: json['displayName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      userName: json['userName'] as String? ?? '',
      age: json['age'] as int? ?? 0,
      profilePicturePath: json['profilePicturePath'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'displayName': displayName,
      'email': email,
      'userName': userName,
      'age': age,
      'profilePicturePath': profilePicturePath,
    };
  }

  UserEntity toEntity() {
    return UserEntity(
      displayName: displayName,
      email: email,
      userName: userName,
      age: age,
      profilePicturePath: profilePicturePath,
    );
  }

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      displayName: entity.displayName,
      email: entity.email,
      userName: entity.userName,
      age: entity.age,
      profilePicturePath: entity.profilePicturePath,
    );
  }
}
