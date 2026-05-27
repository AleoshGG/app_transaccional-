import 'package:app_transaccional/features/users/students/domain/repositories/student_repository.dart';

class DeleteStudentByIdUseCase {
  final StudentRepository repository;

  DeleteStudentByIdUseCase(this.repository);

  Future<void> execute({required String id}) {
    return repository.deleteById(id: id);
  }

}