import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String? authUserId;
  final String name;
  final String email;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    this.authUserId,
    required this.name,
    required this.email,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, authUserId, name, email, createdAt];
}
