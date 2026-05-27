import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/datasources/local/auth_local_data_source.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/sign_in_use_case.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../network/token_interceptor.dart';

class DI {
  // Singletons (Instancias únicas)
  static late final SharedPreferences _sharedPreferences;
  static late final http.Client _baseHttpClient;
  static late final http.Client _interceptedHttpClient;
  
  static late final AuthLocalDataSource _authLocalDataSource;
  static late final AuthRemoteDataSource _authRemoteDataSource;
  static late final AuthRepository _authRepository;
  static late final SignInUseCase _signInUseCase;

  // Inicializador de todas las dependencias
  static Future<void> init() async {
    // 0. Plugins
    _sharedPreferences = await SharedPreferences.getInstance();

    // 1. DataSources (Local)
    _authLocalDataSource = AuthLocalDataSourceImpl(sharedPreferences: _sharedPreferences);

    // 2. Core / Network
    _baseHttpClient = http.Client();
    // Aquí inyectamos la magia: envolvemos el cliente con nuestro Interceptor
    _interceptedHttpClient = TokenInterceptor(_baseHttpClient, _authLocalDataSource);

    // 3. DataSources (Remote)
    // Pasamos el cliente interceptado al remote
    _authRemoteDataSource = AuthRemoteDataSourceImpl(client: _interceptedHttpClient);

    // 4. Repositories
    _authRepository = AuthRepositoryImpl(
      remoteDataSource: _authRemoteDataSource,
      localDataSource: _authLocalDataSource,
    );

    // 5. Use Cases
    _signInUseCase = SignInUseCase(_authRepository);
  }

  // Factories
  static AuthProvider get authProvider => AuthProvider(signInUseCase: _signInUseCase);
}
