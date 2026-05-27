

import 'dart:convert';

import 'package:app_transaccional/features/users/users/data/datasources/remote/contants/user_api_constants.dart';
import 'package:app_transaccional/features/users/users/data/models/user_model.dart';
import 'package:http/http.dart' as http;

abstract class UserRemoteDatasource {
  Future<UserModel> save(String email, String password);
}

class UserRemoteDataSourceImpl implements UserRemoteDatasource {
  final http.Client client;

  UserRemoteDataSourceImpl({required this.client});

  @override
  Future<UserModel> save(String email, String password) async {
    final url = Uri.parse('${UserApiConstants.baseUrl}${UserApiConstants.registerEndpoint}');
    final body = jsonEncode({
      'email': email,
      'password': password,
    });

    final response = await client.post(
      url,
      headers: UserApiConstants.headers,
      body: body,
    );

    if (response.statusCode == 201 ) {

      final jsonMap = jsonDecode(response.body);

      if (jsonMap['success'] == true) {
        final data = jsonMap['data'] as Map<String, dynamic>;
        return UserModel.fromJson(data);
      } else {
        final message = jsonMap['message'] ?? 'Error desconocido en el servidor';
        throw Exception(message);
      }
    } else {
      try {
        final errorMap = jsonDecode(response.body);
        throw Exception(errorMap['message'] ?? 'Error');
      } catch (e) {
        throw Exception('Error al crear el usuario: ${response.statusCode}');
      }
    }

  }

}