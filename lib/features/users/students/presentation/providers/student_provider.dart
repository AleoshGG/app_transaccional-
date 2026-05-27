import 'package:flutter/material.dart';
import '../../domain/usecases/create_student_usecase.dart';
import '../../domain/usecases/delete_student_by_id_usecase.dart';
import '../../domain/usecases/find_all_usecase.dart';
import '../../domain/usecases/update_student_usecase.dart';
import 'student_ui_state.dart';

class StudentProvider extends ChangeNotifier {
  final FindAllUseCase _findAllUseCase;
  final CreateStudentUseCase _createStudentUseCase;
  final UpdateStudentUseCase _updateStudentUseCase;
  final DeleteStudentByIdUseCase _deleteStudentByIdUseCase;

  StudentUIState _state = StudentUIState();
  StudentUIState get state => _state;

  StudentProvider({
    required FindAllUseCase findAllUseCase,
    required CreateStudentUseCase createStudentUseCase,
    required UpdateStudentUseCase updateStudentUseCase,
    required DeleteStudentByIdUseCase deleteStudentByIdUseCase,
  })  : _findAllUseCase = findAllUseCase,
        _createStudentUseCase = createStudentUseCase,
        _updateStudentUseCase = updateStudentUseCase,
        _deleteStudentByIdUseCase = deleteStudentByIdUseCase;

  Future<void> loadStudents() async {
    _state = _state.copyWith(status: StudentStatus.loading);
    notifyListeners();

    try {
      final students = await _findAllUseCase.execute();
      _state = _state.copyWith(
        status: StudentStatus.success,
        students: students,
      );
    } catch (e) {
      _state = _state.copyWith(
        status: StudentStatus.error,
        errorMessage: e.toString(),
      );
    } finally {
      notifyListeners();
    }
  }

  Future<void> createStudent({
    required String name,
    required String university,
    required String email,
    required bool active,
  }) async {
    _state = _state.copyWith(status: StudentStatus.loading);
    notifyListeners();

    try {
      await _createStudentUseCase.execute(
        name: name,
        university: university,
        email: email,
        active: active,
      );
      await loadStudents();
    } catch (e) {
      _state = _state.copyWith(
        status: StudentStatus.error,
        errorMessage: e.toString(),
      );
      notifyListeners();
    }
  }

  Future<void> updateStudent({
    required String id,
    required String name,
    required String university,
    required String email,
    required bool active,
  }) async {
    _state = _state.copyWith(status: StudentStatus.loading);
    notifyListeners();

    try {
      await _updateStudentUseCase.execute(
        id: id,
        name: name,
        university: university,
        email: email,
        active: active,
      );
      await loadStudents();
    } catch (e) {
      _state = _state.copyWith(
        status: StudentStatus.error,
        errorMessage: e.toString(),
      );
      notifyListeners();
    }
  }

  Future<void> deleteStudent(String id) async {
    _state = _state.copyWith(status: StudentStatus.loading);
    notifyListeners();

    try {
      await _deleteStudentByIdUseCase.execute(id: id);
      await loadStudents();
    } catch (e) {
      _state = _state.copyWith(
        status: StudentStatus.error,
        errorMessage: e.toString(),
      );
      notifyListeners();
    }
  }
}
