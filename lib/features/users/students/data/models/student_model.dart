import '../../domain/entities/student.dart';

class StudentModel extends Student {
  const StudentModel({
    super.id,
    required super.name,
    required super.university,
    required super.email,
    required super.active
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
        id: json['id'],
        name: json['name'],
        university: json['university'],
        email: json['email'],
        active: json['active']
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'university': university,
      'email': email,
      'active': active,
    };
  }
}