import '../../models/student_model.dart';

abstract class StudentRemoteDatasource {
  Future<StudentModel> create({
   required String name,
    required String university,
    required String email,
    required bool active,
  });

  Future<List<StudentModel>> getAll();
  Future<StudentModel> update({
    required String id,
    required String name,
    required String university,
    required String email,
    required bool active,
  });
  Future<void> deleteById({required String id});
}