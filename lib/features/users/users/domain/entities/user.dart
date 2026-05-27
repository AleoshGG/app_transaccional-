class User {
  final String? _id;
  final String _email;
  final String? _password;

  const User({
    String? id,
    required String email,
    String? password,
  })  : _id = id,
        _email = email,
        _password = password;

  String? get id { return _id; }

  String get email { return _email; }

  String? get password { return _password; }
}
