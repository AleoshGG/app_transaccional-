import 'package:http/http.dart' as http;
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/sign_in_use_case.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';

class DI {
  // Singletons (Instancias únicas)
  static late final http.Client _httpClient;
  static late final AuthRemoteDataSource _authRemoteDataSource;
  static late final AuthRepository _authRepository;
  static late final SignInUseCase _signInUseCase;

  // Inicializador de todas las dependencias
  static Future<void> init() async {
    // 1. Core / Externals
    _httpClient = http.Client();

    // 2. DataSources
    _authRemoteDataSource = AuthRemoteDataSourceImpl(client: _httpClient);

    // 3. Repositories
    _authRepository = AuthRepositoryImpl(remoteDataSource: _authRemoteDataSource);

    // 4. Use Cases
    _signInUseCase = SignInUseCase(_authRepository);
  }

  // Factories (o getters de los viewmodels/providers)
  // Devuelve una nueva instancia del Provider cada vez, o la misma, según decidas. 
  // Para Providers de Flutter, lo normal es crear uno nuevo cuando el widget se construye.
  static AuthProvider get authProvider => AuthProvider(signInUseCase: _signInUseCase);
}
