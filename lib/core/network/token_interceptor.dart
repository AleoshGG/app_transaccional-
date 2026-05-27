import 'package:http/http.dart' as http;
import '../../features/auth/data/datasources/local/auth_local_data_source.dart';

class TokenInterceptor extends http.BaseClient {
  final http.Client _inner;
  final AuthLocalDataSource _localDataSource;

  TokenInterceptor(this._inner, this._localDataSource);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final token = _localDataSource.getToken();

    if (token != null && token.isNotEmpty) {
      request.headers['Authorization'] = 'Bearer $token';
    }
    return _inner.send(request);
  }
}
