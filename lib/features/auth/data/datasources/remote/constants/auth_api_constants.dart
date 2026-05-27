class AuthApiConstants {
  static const String baseUrl = 'https://api.aleosh.online';
  static const String signInEndpoint = '/auth/login';
  
  // Podrías añadir timeouts o headers específicos aquí
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}
