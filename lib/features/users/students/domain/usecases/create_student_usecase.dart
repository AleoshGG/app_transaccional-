import 'package:app_transaccional/features/users/students/domain/entities/student.dart';
import 'package:app_transaccional/features/users/students/domain/repositories/student_repository.dart';

class CreateStudentUseCase {
  final StudentRepository repository;

  CreateStudentUseCase(this.repository);

  Future<Student> execute({
    required String name,
    required String university,
    required String email,
    required bool active
  }) {
    return repository.createStudent(
        name: name,
        university: university,
        email: email,
        active: active
    );
  }
}