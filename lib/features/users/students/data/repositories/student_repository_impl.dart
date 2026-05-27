import 'package:app_transaccional/features/users/students/data/datasources/remote/student_remote_datasource_repository.dart';
import 'package:app_transaccional/features/users/students/domain/entities/student.dart';
import 'package:app_transaccional/features/users/students/domain/repositories/student_repository.dart';

class StudentRepositoryImpl implements StudentRepository {
  final StudentRemoteDatasource remoteDatasource;

  StudentRepositoryImpl({required this.remoteDatasource});

  @override
  Future<Student> createStudent({
    required String name,
    required String university,
    required String email,
    required bool active
  }) async {
    return await remoteDatasource.create(
      name: name,
      university: university,
      email: email,
      active: active,
    );
  }

  @override
  Future<void> deleteById({required String id}) async {
    return await remoteDatasource.deleteById(id: id);
  }

  @override
  Future<List<Student>> findAll() async {
    return await remoteDatasource.getAll();
  }

  @override
  Future<Student> updateStudent({
    required String id, 
    required String name, 
    required String university, 
    required String email, 
    required bool active
  }) async {
    return await remoteDatasource.update(
      id: id,
      name: name,
      university: university,
      email: email,
      active: active,
    );
  }
}
