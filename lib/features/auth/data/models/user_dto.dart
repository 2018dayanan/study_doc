import '../../domain/entities/user_entity.dart';

class UserDto {
  final String id;
  final String? authUserId;
  final String name;
  final String email;
  final String? passwordHash;
  final DateTime createdAt;

  UserDto({
    required this.id,
    this.authUserId,
    required this.name,
    required this.email,
    this.passwordHash,
    required this.createdAt,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['id'],
      authUserId: json['auth_user_id'],
      name: json['name'],
      email: json['email'],
      passwordHash: json['password_hash'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (authUserId != null) 'auth_user_id': authUserId,
      'name': name,
      'email': email,
      if (passwordHash != null) 'password_hash': passwordHash,
    };
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      authUserId: authUserId,
      name: name,
      email: email,
      createdAt: createdAt,
    );
  }
}
