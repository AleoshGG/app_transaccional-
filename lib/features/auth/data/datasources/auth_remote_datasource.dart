import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/token_model.dart';
import 'remote/constants/auth_api_constants.dart';

abstract class AuthRemoteDataSource {
  Future<TokenModel> signIn(String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client client;

  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<TokenModel> signIn(String email, String password) async {
    final url = Uri.parse('${AuthApiConstants.baseUrl}${AuthApiConstants.signInEndpoint}');
    final body = jsonEncode({
      'email': email,
      'password': password,
    });

    final response = await client.post(
      url,
      headers: AuthApiConstants.headers,
      body: body,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {

      final jsonMap = jsonDecode(response.body);
      
      if (jsonMap['success'] == true) {
        final data = jsonMap['data'] as Map<String, dynamic>;
        return TokenModel.fromJson(data);
      } else {
        final message = jsonMap['message'] ?? 'Error desconocido en el servidor';
        throw Exception(message);
      }
    } else {
      try {
        final errorMap = jsonDecode(response.body);
        throw Exception(errorMap['message'] ?? 'Error de autenticación');
      } catch (e) {
        throw Exception('Error al iniciar sesión: ${response.statusCode}');
      }
    }
  }
}
