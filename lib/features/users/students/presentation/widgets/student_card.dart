import 'package:flutter/material.dart';
import 'student_avatar.dart';
import 'student_details.dart';
import 'student_status_indicator.dart';
import 'student_menu.dart';

class StudentCard extends StatelessWidget {
  final String? id;
  final String name;
  final String email;
  final String institution;
  final bool isActive;

  const StudentCard({
    super.key,
    this.id,
    required this.name,
    required this.email,
    required this.institution,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 400),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const StudentAvatar(),
          const SizedBox(width: 12.0),
          Expanded(
            child: StudentDetails(
              name: name,
              email: email,
              institution: institution,
            ),
          ),
          const SizedBox(width: 8.0),
          StudentStatusIndicator(isActive: isActive),
          const SizedBox(width: 8.0),
          StudentMenu(
            id: id,
            name: name,
            email: email,
            university: institution,
            isActive: isActive,
          ),
        ],
      ),
    );
  }
}
