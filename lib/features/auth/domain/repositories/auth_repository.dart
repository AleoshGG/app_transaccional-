import '../entities/token.dart';

abstract class AuthRepository {
  Future<Token> signIn(String email, String password);
}
