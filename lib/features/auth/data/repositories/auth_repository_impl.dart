import '../../domain/entities/token.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/local/auth_local_data_source.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Token> signIn(String email, String password) async {
    final tokenModel = await remoteDataSource.signIn(email, password);

    await localDataSource.saveToken(tokenModel.token);

    return tokenModel;
  }
}
