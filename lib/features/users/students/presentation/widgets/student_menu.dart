import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';
import 'student_form.dart';

class StudentMenu extends StatelessWidget {
  final String? id;
  final String name;
  final String email;
  final String university;
  final bool isActive;

  const StudentMenu({
    super.key,
    this.id,
    required this.name,
    required this.email,
    required this.university,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return PopupMenuButton<String>(
      icon: Icon(
        Icons.more_vert,
        color: colorScheme.onPrimaryContainer.withValues(alpha: 0.8),
      ),
      onSelected: (value) {
        if (value == 'edit') {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => StudentForm(
              title: 'Editar Estudiante',
              id: id,
              initialName: name,
              initialEmail: email,
              initialUniversity: university,
              initialStatus: isActive ? 'Activo' : 'Inactivo',
            ),
          );
        } else if (value == 'delete') {
          _showDeleteDialog(context, colorScheme);
        }
      },
      itemBuilder: (BuildContext context) => [
        const PopupMenuItem(
          value: 'edit',
          child: ListTile(
            leading: Icon(Icons.edit),
            title: Text('Editar'),
            contentPadding: EdgeInsets.zero,
          ),
        ),
        const PopupMenuItem(
          value: 'delete',
          child: ListTile(
            leading: Icon(Icons.delete, color: Colors.red),
            title: Text('Eliminar', style: TextStyle(color: Colors.red)),
            contentPadding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }

  void _showDeleteDialog(BuildContext context, ColorScheme colorScheme) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Eliminar'),
          content: const Text('¿Está seguro de eliminar al estudiante?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext); // Close dialog
                if (id != null) {
                  context.read<StudentProvider>().deleteStudent(id!);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Estudiante eliminado')),
                  );
                }
              },
              child: Text(
                'Sí, eliminar',
                style: TextStyle(color: colorScheme.error),
              ),
            ),
          ],
        );
      },
    );
  }
}

