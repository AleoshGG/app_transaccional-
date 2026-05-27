import '../../domain/entities/student.dart';

enum StudentStatus { initial, loading, success, error }

class StudentUIState {
  final StudentStatus status;
  final List<Student> students;
  final String? errorMessage;

  StudentUIState({
    this.status = StudentStatus.initial,
    this.students = const [],
    this.errorMessage,
  });

  StudentUIState copyWith({
    StudentStatus? status,
    List<Student>? students,
    String? errorMessage,
  }) {
    return StudentUIState(
      status: status ?? this.status,
      students: students ?? this.students,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
