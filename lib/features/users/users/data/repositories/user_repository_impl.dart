import 'package:app_transaccional/features/users/users/data/datasources/remote/user_remote_datasource.dart';
import 'package:app_transaccional/features/users/users/domain/repositories/user_repository.dart';

import '../../domain/entities/user.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDatasource remoteDatasource;

  UserRepositoryImpl({required this.remoteDatasource});

  @override
  Future<User> save(String email, String password) async {
    final userModel = await remoteDatasource.save(email, password);
    return userModel;
  }

}