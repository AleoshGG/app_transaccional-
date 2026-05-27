import 'package:app_transaccional/features/users/students/data/datasources/remote/student_remote_datasource_impl.dart';
import 'package:app_transaccional/features/users/students/data/datasources/remote/student_remote_datasource_repository.dart';
import 'package:app_transaccional/features/users/students/data/repositories/student_repository_impl.dart';
import 'package:app_transaccional/features/users/students/domain/repositories/student_repository.dart';
import 'package:app_transaccional/features/users/students/domain/usecases/create_student_usecase.dart';
import 'package:app_transaccional/features/users/students/domain/usecases/delete_student_by_id_usecase.dart';
import 'package:app_transaccional/features/users/students/domain/usecases/find_all_usecase.dart';
import 'package:app_transaccional/features/users/students/domain/usecases/update_student_usecase.dart';
import 'package:app_transaccional/features/users/users/data/datasources/remote/user_remote_datasource.dart';
import 'package:app_transaccional/features/users/users/data/repositories/user_repository_impl.dart';
import 'package:app_transaccional/features/users/users/domain/repositories/user_repository.dart';
import 'package:app_transaccional/features/users/users/domain/usecases/user_register_usecase.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/datasources/local/auth_local_data_source.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/sign_in_usecase.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/users/users/presentation/providers/user_provider.dart';
import '../../features/users/students/presentation/providers/student_provider.dart';
import '../network/token_interceptor.dart';

class DI {
  // Singletons (Instancias únicas)
  static late final SharedPreferences _sharedPreferences;
  static late final http.Client _baseHttpClient;
  static late final http.Client _interceptedHttpClient;
  
  static late final AuthLocalDataSource _authLocalDataSource;

  static late final AuthRemoteDataSource _authRemoteDataSource;
  static late final UserRemoteDatasource _userRemoteDatasource;
  static late final StudentRemoteDatasource _studentRemoteDatasource;

  static late final AuthRepository _authRepository;
  static late final UserRepository _userRepository;
  static late final StudentRepository _studentRepository;

  static late final SignInUseCase _signInUseCase;
  static late final UserRegisterUsecase _userRegisterUsecase;
  static late final CreateStudentUseCase _createStudentUseCase;
  static late final FindAllUseCase _findAllStudentsUseCase;
  static late final UpdateStudentUseCase _updateStudentUseCase;
  static late final DeleteStudentByIdUseCase _deleteStudentByIdUseCase;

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
    _userRemoteDatasource = UserRemoteDataSourceImpl(client: _interceptedHttpClient);
    _studentRemoteDatasource = StudentRemoteDatasourceImpl(client: _interceptedHttpClient);

    // 4. Repositories
    _authRepository = AuthRepositoryImpl(
      remoteDataSource: _authRemoteDataSource,
      localDataSource: _authLocalDataSource,
    );
    _userRepository = UserRepositoryImpl(remoteDatasource: _userRemoteDatasource);
    _studentRepository = StudentRepositoryImpl(remoteDatasource: _studentRemoteDatasource);

    // 5. Use Cases
    _signInUseCase = SignInUseCase(_authRepository);
    _userRegisterUsecase = UserRegisterUsecase(_userRepository);
    _createStudentUseCase = CreateStudentUseCase(_studentRepository);
    _findAllStudentsUseCase = FindAllUseCase(_studentRepository);
    _updateStudentUseCase = UpdateStudentUseCase(_studentRepository);
    _deleteStudentByIdUseCase = DeleteStudentByIdUseCase(_studentRepository);
  }

  // Factories
  static AuthProvider get authProvider => AuthProvider(signInUseCase: _signInUseCase);
  static UserProvider get userProvider => UserProvider(userRegisterUsecase: _userRegisterUsecase);

  static StudentProvider get studentProvider => StudentProvider(
    findAllUseCase: _findAllStudentsUseCase,
    createStudentUseCase: _createStudentUseCase,
    updateStudentUseCase: _updateStudentUseCase,
    deleteStudentByIdUseCase: _deleteStudentByIdUseCase,
  );
}
