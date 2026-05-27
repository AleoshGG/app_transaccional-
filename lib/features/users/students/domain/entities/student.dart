class Student {
  final String? _id;
  final String _name;
  final String _university;
  final String _email;
  final bool _active;

  const Student({
    String? id,
    required String name,
    required String university,
    required String email,
    required bool active
  }):
  _id = id,
  _name = name,
  _university = university,
  _email = email,
  _active = active;

  String? get id { return _id; }
  String get name { return _name; }
  String get university { return _university; }
  String get email { return _email; }
  bool get active { return _active; }
}