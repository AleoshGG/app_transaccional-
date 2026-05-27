import 'package:app_transaccional/features/users/students/domain/entities/student.dart';
import 'package:app_transaccional/features/users/students/domain/repositories/student_repository.dart';

class UpdateStudentUseCase {
  final StudentRepository repository;

  UpdateStudentUseCase(this.repository);

  Future<Student> execute({
    required String id,
    required String name,
    required String university,
    required String email,
    required bool active,
  }) {
    return repository.updateStudent(
        id: id,
        name: name,
        university: university,
        email: email,
        active: active
    );
  }
}