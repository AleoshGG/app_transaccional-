import 'package:app_transaccional/features/users/students/domain/entities/student.dart';

abstract class StudentRepository {
  Future<Student> createStudent({
    required String name,
    required String university,
    required String email,
    required bool active
  });

  Future<List<Student>> findAll();

  Future<Student> updateStudent({
    required String id,
    required String name,
    required String university,
    required String email,
    required bool active
  });

  Future<void> deleteById({
    required String id,
  });

}