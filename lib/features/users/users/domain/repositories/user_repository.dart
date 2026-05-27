import '../entities/user.dart';

abstract class UserRepository {
  Future<User> save(String email, String password);
}
