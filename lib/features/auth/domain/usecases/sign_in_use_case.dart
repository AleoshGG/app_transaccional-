import '../entities/token.dart';
import '../repositories/auth_repository.dart';

class SignInUseCase {
  final AuthRepository repository;

  SignInUseCase(this.repository);

  Future<Token> execute(String email, String password) {
    return repository.signIn(email, password);
  }
}
