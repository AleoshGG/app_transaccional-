import 'dart:convert';
import 'package:app_transaccional/features/users/students/data/datasources/remote/constats/student_api_constants.dart';
import 'package:app_transaccional/features/users/students/data/datasources/remote/student_remote_datasource_repository.dart';
import 'package:app_transaccional/features/users/students/data/models/student_model.dart';
import 'package:http/http.dart' as http;

class StudentRemoteDatasourceImpl implements StudentRemoteDatasource {
  final http.Client client;
  
  StudentRemoteDatasourceImpl({required this.client});

  @override
  Future<StudentModel> create({required String name, required String university, required String email, required bool active}) async {
    final url = Uri.parse('${StudentApiConstants.baseUrl}${StudentApiConstants.enpoint}');
    final body = jsonEncode({
      'name': name,
      'university': university,
      'email': email,
      'active': active,
    });

    final response = await client.post(
      url,
      headers: StudentApiConstants.headers,
      body: body,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final jsonMap = jsonDecode(response.body);
      if (jsonMap['success'] == true) {
        final data = jsonMap['data'] as Map<String, dynamic>;
        return StudentModel.fromJson(data);
      } else {
        throw Exception(jsonMap['message'] ?? 'Error desconocido al crear estudiante');
      }
    } else {
      try {
        final errorMap = jsonDecode(response.body);
        throw Exception(errorMap['message'] ?? 'Error al crear el estudiante');
      } catch (e) {
        throw Exception('Error al crear el estudiante: ${response.statusCode}');
      }
    }
  }

  @override
  Future<void> deleteById({required String id}) async {
    final url = Uri.parse('${StudentApiConstants.baseUrl}${StudentApiConstants.enpoint}?id=$id');

    final response = await client.delete(
      url,
      headers: StudentApiConstants.headers,
    );

    if (response.statusCode == 200 || response.statusCode == 204) {
      return;
    } else {
      try {
        final errorMap = jsonDecode(response.body);
        throw Exception(errorMap['message'] ?? 'Error al eliminar');
      } catch (e) {
        throw Exception('Error al eliminar el estudiante: ${response.statusCode}');
      }
    }
  }

  @override
  Future<List<StudentModel>> getAll() async {
    final url = Uri.parse('${StudentApiConstants.baseUrl}${StudentApiConstants.enpoint}');
    
    final response = await client.get(
      url,
      headers: StudentApiConstants.headers,
    );

    if (response.statusCode == 200) {
      final jsonMap = jsonDecode(response.body);
      if (jsonMap['success'] == true) {
        final List<dynamic> data = jsonMap['data'];
        return data.map((json) => StudentModel.fromJson(json as Map<String, dynamic>)).toList();
      } else {
        throw Exception(jsonMap['message'] ?? 'Error desconocido al obtener estudiantes');
      }
    } else {
      try {
        final errorMap = jsonDecode(response.body);
        throw Exception(errorMap['message'] ?? 'Error al obtener estudiantes');
      } catch (e) {
        throw Exception('Error al obtener los estudiantes: ${response.statusCode}');
      }
    }
  }

  @override
  Future<StudentModel> update({required String id, required String name, required String university, required String email, required bool active}) async {
    final url = Uri.parse('${StudentApiConstants.baseUrl}${StudentApiConstants.enpoint}');
    final body = jsonEncode({
      'id': id,
      'name': name,
      'university': university,
      'email': email,
      'active': active,
    });

    final response = await client.put(
      url,
      headers: StudentApiConstants.headers,
      body: body,
    );

    if (response.statusCode == 200) {
      final jsonMap = jsonDecode(response.body);
      if (jsonMap['success'] == true) {
        final data = jsonMap['data'] as Map<String, dynamic>;
        return StudentModel.fromJson(data);
      } else {
        throw Exception(jsonMap['message'] ?? 'Error desconocido al actualizar');
      }
    } else {
      try {
        final errorMap = jsonDecode(response.body);
        throw Exception(errorMap['message'] ?? 'Error al actualizar');
      } catch (e) {
        throw Exception('Error al actualizar el estudiante: ${response.statusCode}');
      }
    }
  }
}
