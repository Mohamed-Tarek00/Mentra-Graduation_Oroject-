import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String displayName;
  final String email;
  final String userName;
  final int age;
  final String? profilePicturePath;

  const UserEntity({
    required this.displayName,
    required this.email,
    required this.userName,
    required this.age,
    required this.profilePicturePath,
  });

  UserEntity copyWith({
    String? displayName,
    String? email,
    String? userName,
    int? age,
    String? profilePicture,
  }) {
    return UserEntity(
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      userName: userName?? this.userName,
      age: age?? this.age,
      profilePicturePath: profilePicture ?? this.profilePicturePath,
    );
  }

  @override
  List<Object?> get props => [
    displayName,
    email,
    userName,
    age,
    profilePicturePath,
  ];
}
