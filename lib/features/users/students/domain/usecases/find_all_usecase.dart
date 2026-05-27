import 'package:app_transaccional/features/users/students/domain/entities/student.dart';
import 'package:app_transaccional/features/users/students/domain/repositories/student_repository.dart';

class FindAllUseCase {
  final StudentRepository repository;

  FindAllUseCase(this.repository);

  Future<List<Student>> execute() {
    return repository.findAll();
  }

}