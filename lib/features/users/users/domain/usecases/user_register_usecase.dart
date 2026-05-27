import 'package:app_transaccional/features/users/users/domain/repositories/user_repository.dart';
import '../entities/user.dart';

class UserRegisterUsecase {

  final UserRepository repository;

  UserRegisterUsecase(this.repository);

  Future<User> execute(String email, String password) {
    return repository.save(email, password);
  }

}