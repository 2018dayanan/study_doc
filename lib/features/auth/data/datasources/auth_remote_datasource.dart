import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_dto.dart';

abstract class AuthRemoteDataSource {
  Future<UserDto> register({
    required String name,
    required String email,
    required String password,
  });

  Future<void> signOut();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;

  AuthRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<UserDto> register({
    required String name,
    required String email,
    required String password,
  }) async {
    // 1. Sign up with Supabase Auth
    final response = await supabaseClient.auth.signUp(
      email: email,
      password: password,
    );

    if (response.user == null) {
      throw Exception('Signup failed: No user returned');
    }

    // 2. Store additional user data in public.users
    // Note: We use the password as a placeholder for password_hash for now
    // as per the provided schema requirements.
    final userData = await supabaseClient
        .from('users')
        .insert({
          'auth_user_id': response.user!.id,
          'name': name,
          'email': email,
          'password': password,
        })
        .select()
        .single();

    return UserDto.fromJson(userData);
  }

  @override
  Future<void> signOut() async {
    await supabaseClient.auth.signOut();
  }
}
