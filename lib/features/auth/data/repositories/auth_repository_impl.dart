import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<UserEntity> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final userDto = await remoteDataSource.register(
      name: name,
      email: email,
      password: password,
    );
    return userDto.toEntity();
  }

  @override
  Future<void> signOut() async {
    return await remoteDataSource.signOut();
  }
}
