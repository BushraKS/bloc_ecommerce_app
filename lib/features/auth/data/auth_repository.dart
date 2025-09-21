import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/error/failures.dart';

abstract class AuthRepository {
  Future<String> login(String email, String password);
  Future<String> register(String email, String password);
  Future<void> logout();
  Future<bool> isLoggedIn();
  Future<String?> getUserId();
}

class AuthRepositoryImpl implements AuthRepository {
  final SupabaseClient client;
  AuthRepositoryImpl(this.client);

  @override
  Future<String> login(String email, String password) async {
    try {
      final res = await client.auth.signInWithPassword(email: email, password: password);
      if (res.session != null) {
        return res.session!.user.id;
      }
      throw AuthFailure('Login failed');
    } catch (e) {
      throw AuthFailure(e.toString());
    }
  }

  @override
  Future<String> register(String email, String password) async {
    try {
      final res = await client.auth.signUp(email: email, password: password);
      if (res.user != null) return res.user!.id;
      throw AuthFailure('Register failed');
    } catch (e) {
      throw AuthFailure(e.toString());
    }
  }

  @override
  Future<void> logout() async {
    try {
      await client.auth.signOut();
    } catch (e) {
      throw AuthFailure(e.toString());
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    final session = client.auth.currentSession;
    return session != null;
  }

  @override
  Future<String?> getUserId() async {
    return client.auth.currentSession?.user.id;
  }
}
